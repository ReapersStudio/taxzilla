import { Account } from '../entities/account.schema';
import { BadRequestException, forwardRef, Inject, Injectable, Logger } from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { Model, Types } from 'mongoose';
import { CreateAccountDto } from '../dto/create-account.dto';
import { UpdateAccountDto } from '../dto/update-account.dto';
import { AccountAccess } from '../entities/account-access.schema';
import { AccountType, BasicSortBy, Collections, EventData, Events, ManagedBy, MigrateCROEvent, PaginationResponse, SortOrder } from '@app/shared';
import { GetAccountsDto } from '../dto/get-accounts.dto';
import { PutObjectCommandOutput } from '@aws-sdk/client-s3';
import { ClientsService } from 'src/clients/service/clients.service';
import { AgentsService } from 'src/agents/service/agents.service';
import { DateTime } from 'luxon';
import { EventEmitter2, OnEvent } from '@nestjs/event-emitter';
import { ClientCreatedEvent } from 'src/clients/dto/client-created.event';
import { CreateClientDto } from 'src/clients/dto/create-client.dto';
import { AgentDeactivatedEvent } from 'src/agents/dto/agent-deactivated.event';
import { AccountCreatedEvent } from '../dto/account-created.event';
import { EmployeesService } from 'src/employees/service/employees.service';
import { S3Service } from '@app/s3';

@Injectable()
export class AccountsService {

    private readonly populateQuery = [
        { path: 'agent', select: 'name profilePicture' },
        { path: 'cro', select: 'name profilePicture' },
        { path: 'branch', select: 'name' },
        { path: 'createdBy', select: 'name profilePicture' },
        { path: 'updatedBy', select: 'name profilePicture' },
        { path: 'industry', select: 'name' },
        { path: 'subIndustry', select: 'name' },
    ];

    constructor(
        @InjectModel(Collections.accounts) private readonly accountModel: Model<Account>,
        @InjectModel(Collections.accountAccess) private readonly accountAccessModel: Model<AccountAccess>,
        @Inject(forwardRef(() => AgentsService)) private readonly agentsService: AgentsService,
        @Inject(forwardRef(() => ClientsService)) private readonly clientsService: ClientsService,
        @Inject(EmployeesService) private readonly employeesService: EmployeesService,
        private readonly eventEmitter: EventEmitter2,
        private readonly s3Service: S3Service,
    ) { }


    /** Create a new Account.
     * 
     * @param createAccountDto 
     * @returns 
     */
    async create(createAccountDto: CreateAccountDto): Promise<Account> {

        // Check wheather the client is valid.
        const client = await this.clientsService.findOne(createAccountDto.clientId, true);
        if (!client) throw new BadRequestException('Client not found');

        // Find the branch of the creating employee.
        if (createAccountDto.createdBy != null) {
            const employee = await this.employeesService.findOne(createAccountDto.createdBy, true);
            if (employee) createAccountDto.branch = employee.branch?._id.toString();
        }

        const createdAccount = new this.accountModel(createAccountDto);
        if (client.cro?._id) createdAccount.cro = client.cro?._id;

        // Add agent data.
        if (client.agent) {
            const agent = await this.agentsService.findOne(client.agent._id, true);
            if (agent) {
                createdAccount.agent = client.agent._id;
                createdAccount.managedBy = client.managedBy;
            }
            if (client.managedBy == ManagedBy.taxzilla) {
                createdAccount.managedUntil = DateTime.now().minus({ days: 1 }).toJSDate();
            }
        }

        await createdAccount.save();

        // TODO: can move to event?
        const accessAccount = new this.accountAccessModel({
            _id: createdAccount._id,
            ownedBy: createAccountDto.clientId
        });
        await accessAccount.save();

        // Emit Account Created Event
        const accountCreatedEvent = new AccountCreatedEvent();
        accountCreatedEvent.account = createdAccount;
        this.eventEmitter.emit(
            Events.accountCreated,
            accountCreatedEvent,
        );

        return await createdAccount.populate(this.populateQuery);
    }



    /**
     * Retrieves a paginated list of accounts that match the provided filters and the caller's access constraints.
     *
     * The method:
     * - Builds an access filter (`accountAccessQuery`) based on ownership (ownedBy / client).
     * - Builds an account-level filter (`accountQuery`) from the fields in GetAccountsDto. Supported filters:
     *   - client (ownedBy) — $in
     *   - accountType — $in
     *   - agent — $in
     *   - branch — $in (each id converted to Types.ObjectId)
     *   - coreBusiness — $in
     *   - cro — $in
     *   - employeeCountFrom / employeeCountTo — range using $gte / $lte
     *   - entityType — $in
     *   - industry — $in (each id converted to Types.ObjectId)
     *   - incorporationDateFrom / incorporationDateTo — date range using $gte / $lte
     *   - isActive — exact boolean match
     *   - managedBy — exact match
     *   - managedUntilFrom / managedUntilTo — range using $gte / $lte
     *   - name — case-insensitive regex match
     *   - subIndustry — $in (each id converted to Types.ObjectId)
     *   - turnoverFrom / turnoverTo — numeric range using $gte / $lte
     * - Constructs an aggregation pipeline on accountAccessModel that:
     *   1. $match on access constraints
     *   2. $lookup into the accounts collection with the account-level pipeline (accountQuery)
     *   3. $unwind the joined account documents
     *   4. $replaceRoot to use the account document as the root
     *   5. $sort by the requested field (defaults to BasicSortBy.createdAt) and order (asc => 1, otherwise => -1)
     *   6. $skip and $limit for pagination
     * - Builds a separate aggregation pipeline to compute the total count using $count.
     * - Populates the matched account documents using accountModel.populate(...) with this.populateQuery.
     *
     * Notes:
     * - Sorting defaults to BasicSortBy.createdAt when sortBy is not provided. Non-asc sortOrder is treated as descending.
     * - Branch/industry/subIndustry ids are expected to be convertible to MongoDB ObjectId.
     * - Page and limit are used directly to compute skip/limit; calling code should ensure they are valid positive integers.
     * - The function performs two DB aggregations (paged data and count) and a populate operation; for large result sets this may be resource intensive.
     *
     * @async
     * @param getAccountsDto - DTO containing filters, sorting and pagination options:
     *   - page: number (1-based)
     *   - limit: number
     *   - sortBy?: string
     *   - sortOrder?: SortOrder
     *   - and other filter properties listed above (client, accountType, agent, branch, coreBusiness, cro,
     *     employeeCountFrom/To, entityType, industry, incorporationDateFrom/To, isActive, managedBy,
     *     managedUntilFrom/To, name, subIndustry, turnoverFrom/To)
     * @returns Promise<PaginationResponse<Account[]>> - An object with:
     *   - items: populated Account[] for the current page
     *   - total: total number of matching accounts (number)
     *   - page: the requested page number
     *   - limit: the requested page size
     * @throws {Error} If any database operation (aggregation or populate) fails. Caller should handle/propagate errors.
     * @remarks Use this method when you need server-side filtered, sorted and paginated account lists that respect access
     * constraints. Validate DTO inputs (page, limit, id formats, and ranges) before calling to avoid runtime errors.
     */
    async findAll(getAccountsDto: GetAccountsDto): Promise<PaginationResponse<Account[]>> {
        let accountAccessQuery: any = {};
        if (getAccountsDto.client) {
            accountAccessQuery.ownedBy = { $in: getAccountsDto.client };
        }


        let accountQuery: any = {};
        if (getAccountsDto.accountType) {
            accountQuery.accountType = { $in: getAccountsDto.accountType };
        }
        if (getAccountsDto.agent) {
            accountQuery.agent = { $in: getAccountsDto.agent };
        }
        if (getAccountsDto.branch) {
            accountQuery.branch = { $in: getAccountsDto.branch.map(id => new Types.ObjectId(id)) };
        }
        if (getAccountsDto.coreBusiness) {
            accountQuery.coreBusiness = { $in: getAccountsDto.coreBusiness };
        }
        if (getAccountsDto.cro) {
            accountQuery.cro = { $in: getAccountsDto.cro };
        }
        if (getAccountsDto.employeeCountFrom || getAccountsDto.employeeCountTo) {
            let employeeCountQuery: any = {};
            if (getAccountsDto.employeeCountFrom) employeeCountQuery.$gte = getAccountsDto.employeeCountFrom;
            if (getAccountsDto.employeeCountTo) employeeCountQuery.$lte = getAccountsDto.employeeCountTo;
            accountQuery.employeeCount = employeeCountQuery;
        }
        if (getAccountsDto.entityType) {
            accountQuery.entityType = { $in: getAccountsDto.entityType };
        }
        if (getAccountsDto.industry) {
            accountQuery.industry = { $in: getAccountsDto.industry.map(id => new Types.ObjectId(id)) };
        }
        if (getAccountsDto.incorporationDateFrom || getAccountsDto.incorporationDateTo) {
            let incorporationDateQuery: any = {};
            if (getAccountsDto.incorporationDateFrom) incorporationDateQuery.$gte = getAccountsDto.incorporationDateFrom;
            if (getAccountsDto.incorporationDateTo) incorporationDateQuery.$lte = getAccountsDto.incorporationDateTo;
            accountQuery.incorporationDate = incorporationDateQuery;
        }
        if (getAccountsDto.isActive != undefined) accountQuery.isActive = getAccountsDto.isActive;
        if (getAccountsDto.managedBy) {
            accountQuery.managedBy = getAccountsDto.managedBy;
        }
        if (getAccountsDto.managedUntilFrom || getAccountsDto.managedUntilTo) {
            let managedUntilQuery: any = {};
            if (getAccountsDto.managedUntilFrom) managedUntilQuery.$gte = getAccountsDto.managedUntilFrom;
            if (getAccountsDto.managedUntilTo) managedUntilQuery.$lte = getAccountsDto.managedUntilTo;
            accountQuery.managedUntil = managedUntilQuery;
        }
        if (getAccountsDto.name) {
            accountQuery.name = { $regex: getAccountsDto.name, $options: "i" };
        }
        if (getAccountsDto.subIndustry) {
            accountQuery.subIndustry = { $in: getAccountsDto.subIndustry.map(id => new Types.ObjectId(id)) };
        }
        if (getAccountsDto.turnoverFrom || getAccountsDto.turnoverTo) {
            let turnoverQuery: any = {};
            if (getAccountsDto.turnoverFrom) turnoverQuery.$gte = getAccountsDto.turnoverFrom;
            if (getAccountsDto.turnoverTo) turnoverQuery.$lte = getAccountsDto.turnoverTo;
            accountQuery.turnover = turnoverQuery;
        }

        let sort: any = {};
        sort[`${getAccountsDto.sortBy ?? BasicSortBy.createdAt}`] = getAccountsDto.sortOrder == SortOrder.asc ? 1 : -1;

        const matchAggregationPipeline: any = [
            {
                $match: accountAccessQuery
            },
            {
                $lookup: {
                    from: Collections.accounts,
                    localField: '_id',
                    foreignField: '_id',
                    as: 'account',
                    pipeline: [
                        {
                            $match: accountQuery
                        }
                    ]
                }
            },
            {
                $unwind: '$account'
            }
        ];

        let pagenatedAggregationPipeline = [...matchAggregationPipeline,
        {
            $replaceRoot: {
                newRoot: '$account'
            }
        },
        {
            $sort: sort
        },
        {
            $skip: (getAccountsDto.page - 1) * getAccountsDto.limit
        },
        {
            $limit: getAccountsDto.limit
        }
        ];

        let countAggregationPipeline = [...matchAggregationPipeline,
        {
            $count: 'count'
        }
        ];

        const matchedData = await this.accountAccessModel.aggregate(pagenatedAggregationPipeline).exec();

        const totalCount = await this.accountAccessModel.aggregate(countAggregationPipeline).exec();

        const accounts = await this.accountModel.populate(matchedData, this.populateQuery);


        return {
            items: accounts,
            total: totalCount[0]?.count ?? 0,
            page: getAccountsDto.page,
            limit: getAccountsDto.limit,
        }

    }

    /**  Dynamicaly run query.
     * 
     * Used for compliance calculation.
     * 
     * @param query 
     * @returns 
     */
    async find(query: any): Promise<Account[]> {

        return await this.accountModel.find(query);
    }


    /**
     * 
     * @param id 
     * @param isActive 
     * @returns 
     */
    async findOne(id: Types.ObjectId, isActive?: boolean): Promise<Account | null> {
        let query: any = {};
        query._id = id;

        if (isActive !== undefined) {
            query.isActive = isActive;
        }
        return this.accountModel.findOne(query).populate(this.populateQuery).exec();
    }


    /**
     * 
     * @param id 
     * @param updateAccountDto 
     * @returns 
     */
    async update(id: Types.ObjectId, updateAccountDto: UpdateAccountDto): Promise<Account | null> {
        return this.accountModel.findOneAndUpdate({ _id: id }, updateAccountDto, { new: true }).populate(this.populateQuery).exec();
    }


    /**
     * 
     * @param id 
     * @param isActive 
     * @returns 
     */
    async updateActivate(id: Types.ObjectId, isActive: boolean = true): Promise<Account | null> {
        const updatedAccount = await this.accountModel.findOne({ _id: id }).exec();

        if (!updatedAccount || updatedAccount.isActive == isActive) {
            return null;
        }
        updatedAccount.isActive = isActive;
        await updatedAccount.save();
        // TODO: Stop recurring their jobs.
        return updatedAccount.populate(this.populateQuery);
    }


    /**
     * 
     * @param id 
     * @param fileName 
     * @param file 
     * @returns 
     */
    async updateProfilePicture(id: Types.ObjectId, fileName: string, file: Buffer): Promise<PutObjectCommandOutput | null> {
        const account = await this.accountModel.findOne({ _id: id }).exec();

        if (!account) {
            return null;

        }

        const location: string = "accounts/" + account._id.toString() + "/profile-picture/" + fileName;
        const uploadResult: PutObjectCommandOutput = await this.s3Service.upload(location, file, true);

        const pictureUrl = `https://${process.env.AWS_BUCKET}.s3.${process.env.AWS_REGION}.amazonaws.com/${location}`;

        account.picture = pictureUrl;
        await account.save();

        return uploadResult;
    }


    /** Create account for a client.
     * 
     * @param payload 
     */
    @OnEvent(Events.clientCreated)
    async handleClientCreatedEvent(payload: ClientCreatedEvent) {
        try {
            const createAccountDto: CreateAccountDto = new CreateAccountDto();
            createAccountDto.accountType = payload.createClientDto.accountType;
            createAccountDto.clientId = payload.client._id;
            createAccountDto.contactNumbers = [payload.client.user.contactNumber];
            createAccountDto.primaryEmail = payload.client?.user?.email;
            createAccountDto.createdBy = payload.client.createdBy?._id;
            createAccountDto.name = payload.createClientDto.accountType === AccountType.individual
                ? payload.client.user.name.first : payload.createClientDto.businessName;

            if (payload.createClientDto instanceof CreateClientDto) {
                createAccountDto.cro = payload.createClientDto.cro;
                createAccountDto.agent = payload.createClientDto.agent;
            }

            await this.create(createAccountDto);
        } catch (error) {
            Logger.error(error);
        }

    }

    @OnEvent(Events.agentClientsTransferRequest)
    async agentAccountsTransferRequest(id: string) {

        const accounts = await this.accountModel.updateMany(
            {
                agent: id,
                managedBy: ManagedBy.agent,
            },
            {
                managedBy: ManagedBy.taxzilla,
                managedUntil: Date.now(),
            }
        );
        Logger.log(`Total Transferd accounts : ${accounts.matchedCount}`);
    }


    /** Update accounts of a agent.
    * 
    * @param payload [AgentDeactivatedEvent]
    */
    @OnEvent(Events.agentDeactivated)
    async handleAgentDeactivatedEvent(payload: AgentDeactivatedEvent) {

        await this.agentAccountsTransferRequest(payload.agent._id)

    }


    @OnEvent(Events.employeeCROMigration)
    async handleEmployeeCROMigrationEvent(migrateCROEvent: MigrateCROEvent) {
        try {
            const accountsToMigrate = await this.accountModel.find({ cro: migrateCROEvent.data.oldCRO, isActive: true });

            // TODO: Update status in event.
            migrateCROEvent.data.accounts = accountsToMigrate.map(account => {
                const eventData = new EventData();
                eventData._id = account._id.toString();
                return eventData;
            });

            for (const account of accountsToMigrate) {
                account.cro = migrateCROEvent.data.newCRO;
                await account.save();
            }

        } catch (error) {
            Logger.error(error);
        }
    }
}
