import { forwardRef, HttpException, HttpStatus, Inject, Logger } from '@nestjs/common';
import { CreateClientDto } from '../dto/create-client.dto';
import { UpdateClientDto } from '../dto/update-client.dto';
import { InjectModel } from '@nestjs/mongoose';
import { Collections, EventData, Events, ManagedBy, MigrateCROEvent, PaginationResponse, SortOrder } from '@app/shared';
import { Model, Types } from 'mongoose';
import { Account } from 'src/accounts/entities/account.schema';
import { AccountsService } from 'src/accounts/service/accounts.service';
import { GetAccountsDto } from 'src/accounts/dto/get-accounts.dto';
import { UserType } from '@app/shared/model/enum/user-type.enum';
import { UserService } from 'src/users/service/user.service';
import { GetClientsDto } from '../dto/get-clients.dto';
import { RegistrationStatus } from '@app/shared/model/enum/registration-status.enum';
import { CreateClientForUserDto } from '../dto/create-client-for-user.dto';
import { EventEmitter2, OnEvent } from '@nestjs/event-emitter';
import { ClientCreatedEvent } from '../dto/client-created.event';
import { AgentDeactivatedEvent } from 'src/agents/dto/agent-deactivated.event';
import { EmployeesService } from 'src/employees/service/employees.service';
import { UpdateUserDto } from 'src/users/dto/update-user.dto';
import { Client, PopulatedClient } from '../entities/client.schema';


export class ClientsService {


  private readonly populateQuery = [
    {
      path: 'user', populate: [
        { path: 'createdBy', select: 'name profilePicture' },
        { path: 'referredBy', select: 'name profilePicture' }
      ]
    },
    { path: 'agent', select: 'name profilePicture' },
    { path: 'createdBy', select: 'name profilePicture' },
    { path: 'cro', select: 'name profilePicture' },
  ];


  constructor(
    @InjectModel(Collections.clients) private readonly clientModel: Model<Client>,
    @Inject(forwardRef(() => AccountsService)) private readonly accountsService: AccountsService,
    @Inject(EmployeesService) private readonly employeesService: EmployeesService,
    @Inject(UserService) private readonly userService: UserService,
    private readonly eventEmitter: EventEmitter2
  ) { }


  /** 
   * 
   * @param createClientDto 
   * @param createdBy 
   * @returns 
   */
  async create(createClientDto: CreateClientDto, createdBy: string): Promise<PopulatedClient> {

    createClientDto.userType = UserType.client;
    createClientDto.createdBy = createdBy;

    const creatingEmployee = await this.employeesService.findOne(createdBy, true);

    if (creatingEmployee) {
      createClientDto.branch = creatingEmployee.branch?._id.toString();
    }

    const createdClient = new this.clientModel(createClientDto);

    const createdUser = await this.userService.createUser(createClientDto, createdBy);
    createdClient._id = createdUser.user._id;
    createdClient.user = createdUser.user._id;
    if (createClientDto.agent) {
      createdClient.managedBy = ManagedBy.agent;
    }

    await createdClient.save();
    const populatedClient = await createdClient.populate<PopulatedClient>(this.populateQuery);

    const clientCreatedEvent = new ClientCreatedEvent();
    clientCreatedEvent.client = populatedClient;
    clientCreatedEvent.createClientDto = createClientDto;

    this.eventEmitter.emit(
      Events.clientCreated,
      clientCreatedEvent,
    );

    return populatedClient;
  }


  /**
   * 
   * @param createClientForUserDto 
   * @param createdBy 
   * @returns 
   */
  async createClientForUser(createClientForUserDto: CreateClientForUserDto, createdBy: string): Promise<PopulatedClient> {

    const user = await this.userService.findOne(createClientForUserDto.userId);

    if (!user) {
      throw new HttpException('User not found', HttpStatus.NOT_FOUND);
    }

    if (user.isClient) {
      throw new HttpException('User is already a client', HttpStatus.BAD_REQUEST);
    }

    const creatingEmployee = await this.employeesService.findOne(createdBy, true);

    const client = new this.clientModel({
      _id: createClientForUserDto.userId,
      user: createClientForUserDto.userId,
      createdBy: createdBy,
      branch: creatingEmployee?.branch?._id.toString(),
    });

    await client.save();

    const populatedClient = await client.populate<PopulatedClient>(this.populateQuery);

    await this.userService.updateUserType(createClientForUserDto.userId, UserType.client, createdBy);

    const clientCreatedEvent = new ClientCreatedEvent();
    clientCreatedEvent.client = populatedClient;
    clientCreatedEvent.createClientDto = createClientForUserDto;

    this.eventEmitter.emit(
      Events.clientCreated,
      clientCreatedEvent,
    );

    return populatedClient;
  }


  /**
   * 
   * @param getClientsDto 
   * @returns 
   */
  async findAll(getClientsDto: GetClientsDto): Promise<PaginationResponse<Client[]>> {
    let clientQuery: any = {};
    if (getClientsDto.isActive != undefined) clientQuery.isActive = getClientsDto.isActive;

    if (getClientsDto.agent) {
      clientQuery.agent = { $in: getClientsDto.agent };
    }

    if (getClientsDto.managedBy) {
      clientQuery.managedBy = getClientsDto.managedBy;
    }

    if (getClientsDto.branch) {
      clientQuery.branch = { $in: getClientsDto.branch.map(id => new Types.ObjectId(id)) };
    }

    if (getClientsDto.cro) {
      clientQuery.cro = { $in: getClientsDto.cro };
    }


    const userMatchQuery: any = {};
    userMatchQuery.registrationStatus = { $in: [RegistrationStatus.approved, RegistrationStatus.adminCreated] };

    if (getClientsDto.country) {
      userMatchQuery['address.country'] = { $in: getClientsDto.country };
    }
    if (getClientsDto.district) {
      userMatchQuery['address.district'] = { $in: getClientsDto.district };
    }
    if (getClientsDto.state) {
      userMatchQuery['address.state'] = { $in: getClientsDto.state };
    }
    if (getClientsDto.createdBy) {
      userMatchQuery.createdBy = { $in: getClientsDto.createdBy };
    }
    if (getClientsDto.referredBy) {
      userMatchQuery.referredBy = { $in: getClientsDto.referredBy };
    }

    if (getClientsDto.name) {
      userMatchQuery['$or'] = [
        { 'name.first': { $regex: getClientsDto.name, $options: "i" } },
        { 'name.middle': { $regex: getClientsDto.name, $options: "i" } },
        { 'name.last': { $regex: getClientsDto.name, $options: "i" } },
      ];
    }

    let sort: any = {};
    sort[`user.${getClientsDto.sortBy}`] = getClientsDto.sortOrder == SortOrder.asc ? 1 : -1;

    const matchAggregationPipeline = [
      {
        $match: clientQuery
      },
      {
        $lookup: {
          from: Collections.users,
          localField: 'user',
          foreignField: '_id',
          pipeline: [
            { $match: userMatchQuery },
          ],
          as: 'userDetail',
        }
      },
      {
        $addFields: {
          isMatched: {
            $cond: {
              if: { $eq: [{ $size: '$userDetail' }, 0] },
              then: false,
              else: true
            }
          }
        }
      },
      {
        $match: {
          isMatched: true
        }
      }
    ];

    const paginatedAggregationPipeline = [
      ...matchAggregationPipeline,
      {
        $project: {
          user: { $arrayElemAt: ["$userDetail", 0] },
          cro: 1,
          agent: 1,
          isActive: 1,
        }
      },
      {
        $sort: sort
      },
      {
        $skip: (getClientsDto.page - 1) * getClientsDto.limit
      },
      {
        $limit: getClientsDto.limit
      }
    ];

    const countAggregationPipeline = [
      ...matchAggregationPipeline,
      {
        $count: 'count'
      }
    ];

    const matchedData = await this.clientModel.aggregate(paginatedAggregationPipeline);

    const totalCount = await this.clientModel.aggregate(countAggregationPipeline);

    const clients = await this.clientModel.populate(matchedData, this.populateQuery);

    return {
      items: clients,
      total: totalCount[0]?.count ?? 0,
      page: getClientsDto.page,
      limit: getClientsDto.limit
    };
  }


  /**
   * 
   * @param id 
   * @param isActive 
   * @returns 
   */
  async findOne(id: string, isActive: boolean): Promise<PopulatedClient | null> {
    let query: any = {};
    query._id = id;
    if (isActive !== undefined) {
      query.isActive = isActive;
    }

    return this.clientModel.findOne(query).populate<PopulatedClient>(this.populateQuery).exec();

  }


  /**
   * 
   * @param id 
   * @param getAccountsDto 
   * @returns 
   */
  async findAccountsOfClient(id: string, getAccountsDto: GetAccountsDto): Promise<PaginationResponse<Account[]>> {
    getAccountsDto.client = [id];
    return await this.accountsService.findAll(getAccountsDto);
  }


  /**
   * 
   * @param id 
   * @param updateClientDto 
   * @returns 
   */
  async update(id: string, updateClientDto: UpdateClientDto, updatedBy: string): Promise<Client | null> {
    if (updateClientDto.referredBy) {
      const updateUserDto = new UpdateUserDto();
      updateUserDto.referredBy = updateClientDto.referredBy;
      await this.userService.update(id, updateUserDto, updatedBy)
    }

    return this.clientModel.findOneAndUpdate(
      { _id: id },
      updateClientDto,
      { new: true }
    ).populate(this.populateQuery).exec();
  }


  /** Activate or Deactivate the client.
   * 
   * @param id 
   * @param isActive 
   * @returns 
   */
  async updateActivate(id: string, isActive: boolean = true): Promise<Client | null> {
    const updatedClient = await this.clientModel.findOne({ _id: id }).populate(this.populateQuery).exec();

    if (!updatedClient || updatedClient.isActive == isActive) {
      return null;
    }

    await this.userService.updateActivate(id, isActive);

    updatedClient.isActive = isActive;
    await updatedClient.save();
    // TODO: Stop recurring the client jobs.
    return await updatedClient.populate(this.populateQuery);
  }

  async transferManagedBy(id: string): Promise<PopulatedClient> {
    const client = await this.clientModel.findById(id);
    if (!client) {
      throw new HttpException('Client not found', HttpStatus.BAD_REQUEST)
    }
    if (client.managedBy != ManagedBy.agent) {
      throw new HttpException('Client already managed by taxzilla', HttpStatus.BAD_REQUEST)
    }

    client.managedBy = ManagedBy.taxzilla;
    client.managedUntil = new Date();

    await client.save()

    return await client.populate<PopulatedClient>(this.populateQuery);
  }


  /// Change Managed By to Taxzilla.
  @OnEvent(Events.agentClientsTransferRequest)
  async agentClientsTransferRequest(id: string) {
    const clients = await this.clientModel.updateMany(
      {
        agent: id,
        managedBy: ManagedBy.agent,
      },
      {
        managedBy: ManagedBy.taxzilla,
        managedUntil: new Date(),
      }
    ).exec();

    Logger.log(`Total Clients Transfer: ${clients.modifiedCount}`)

  }


  /** Update client of a agent.
   * 
   * @param payload [AgentDeactivatedEvent]
   */
  @OnEvent(Events.agentDeactivated)
  async handleAgentDeactivatedEvent(payload: AgentDeactivatedEvent) {
    await this.agentClientsTransferRequest(payload.agent._id);
  }


  @OnEvent(Events.employeeCROMigration)
  async handleEmployeeCROMigrationEvent(migrateCROEvent: MigrateCROEvent) {
    try {
      const clientsToMigrate = await this.clientModel.find({ cro: migrateCROEvent.data.oldCRO });

      // TODO: Update status in event.
      migrateCROEvent.data.clients = clientsToMigrate.map(client => {
        const eventData = new EventData();
        eventData._id = client._id;
        return eventData;
      });

      for (const client of clientsToMigrate) {
        client.cro = migrateCROEvent.data.newCRO;
        await client.save();
      }

    } catch (error) {
      Logger.error(error);
    }
  }

}