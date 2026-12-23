import { InjectModel } from '@nestjs/mongoose';
import { Model } from 'mongoose';
import { CreateAgentDto } from '../dto/create-agent.dto';
import { UpdateAgentDto } from '../dto/update-agent.dto';
import { Agent } from '../entities/agent.schema';
import { UserType } from '@app/shared/model/enum/user-type.enum';
import { BadRequestException, HttpException, HttpStatus, Inject } from '@nestjs/common';
import { UserService } from 'src/users/service/user.service';
import { Collections, Events, PaginationResponse, SortOrder } from '@app/shared';
import { GetAgentsDto } from '../dto/get-agents.dto';
import { RegistrationStatus } from '@app/shared/model/enum/registration-status.enum';
import { CreateAgentForUserDto } from '../dto/create-agent-for-user.dto';
import { EventEmitter2 } from '@nestjs/event-emitter';
import { AgentDeactivatedEvent } from '../dto/agent-deactivated.event';
import { EmployeesService } from 'src/employees/service/employees.service';


export class AgentsService {

  private readonly populateQuery = [
    {
      path: 'user', populate: [
        { path: 'createdBy', select: 'name profilePicture' },
        { path: 'referredBy', select: 'name profilePicture' }
      ]
    }
  ];

  constructor(
    @InjectModel(Collections.agents) private readonly agentModel: Model<Agent>,
    @Inject(EmployeesService) private readonly employeesService: EmployeesService,
    @Inject(UserService) private readonly userService: UserService,

    private readonly eventEmitter: EventEmitter2
  ) { }


  /**
   * 
   * @param createAgentDto 
   * @param user 
   * @returns 
   */
  async create(createAgentDto: CreateAgentDto, user: string): Promise<Agent> {

    createAgentDto.createdBy = user;
    createAgentDto.userType = UserType.agent;

    const creatingEmployee = await this.employeesService.findOne(user, true);

    if (creatingEmployee) {
      createAgentDto.branch = creatingEmployee.branch?._id.toString();
    }

    const createdAgent = new this.agentModel(createAgentDto);

    const createdUser = await this.userService.createUser(createAgentDto, user);
    createdAgent._id = createdUser.user._id;
    createdAgent.user = createdUser.user._id;

    await createdAgent.save();
    return await createdAgent.populate(this.populateQuery);
  }


  /**
   * 
   * @param createAgentForUserDto 
   * @param createdBy 
   * @returns 
   */
  async createAgentProfileForUser(createAgentForUserDto: CreateAgentForUserDto, createdBy: string): Promise<Agent> {

    const user = await this.userService.findOne(createAgentForUserDto.userId);

    if (!user) {
      throw new HttpException('User not found', HttpStatus.NOT_FOUND);
    }

    if (user.isAgent) {
      throw new HttpException('User is already an agent', HttpStatus.BAD_REQUEST);
    }

    const creatingEmployee = await this.employeesService.findOne(createdBy, true);

    const agent = new this.agentModel({
      _id: createAgentForUserDto.userId,
      user: createAgentForUserDto.userId,
      createdBy: createdBy,
      branch: creatingEmployee?.branch?._id.toString()
    });

    await agent.save();

    await this.userService.updateUserType(createAgentForUserDto.userId, UserType.agent, createdBy);

    return await agent.populate(this.populateQuery);

  }


  /**
   * 
   * @param getAgentsDto 
   * @returns 
   */
  async findAll(getAgentsDto: GetAgentsDto): Promise<PaginationResponse<Agent[]>> {
    let agentQuery = {};
    if (getAgentsDto.isActive != undefined) agentQuery = { isActive: getAgentsDto.isActive };

    const userMatchQuery: any = {};
    userMatchQuery.registrationStatus = { $in: [RegistrationStatus.approved, RegistrationStatus.adminCreated] };

    if (getAgentsDto.country) {
      userMatchQuery['address.country'] = { $in: getAgentsDto.country };
    }
    if (getAgentsDto.district) {
      userMatchQuery['address.district'] = { $in: getAgentsDto.district };
    }
    if (getAgentsDto.state) {
      userMatchQuery['address.state'] = { $in: getAgentsDto.state };
    }
    if (getAgentsDto.createdBy) {
      userMatchQuery.createdBy = { $in: getAgentsDto.createdBy };
    }
    if (getAgentsDto.referredBy) {
      userMatchQuery.referredBy = { $in: getAgentsDto.referredBy };
    }

    if (getAgentsDto.name) {
      userMatchQuery['$or'] = [
        { 'name.first': { $regex: getAgentsDto.name, $options: "i" } },
        { 'name.middle': { $regex: getAgentsDto.name, $options: "i" } },
        { 'name.last': { $regex: getAgentsDto.name, $options: "i" } },
      ];
    }

    let sort: any = {};
    sort[`user.${getAgentsDto.sortBy}`] = getAgentsDto.sortOrder == SortOrder.asc ? 1 : -1;

    const matchAggregationPipeline = [
      {
        $match: agentQuery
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
          isActive: 1,
        }
      },
      {
        $sort: sort
      },
      {
        $skip: (getAgentsDto.page - 1) * getAgentsDto.limit
      }, {
        $limit: getAgentsDto.limit
      }
    ];

    const countAggregationPipeline = [
      ...matchAggregationPipeline,
      {
        $count: 'count'
      }
    ];

    const matchedData = await this.agentModel.aggregate(paginatedAggregationPipeline);
    const totalCount = await this.agentModel.aggregate(countAggregationPipeline);

    const agents = await this.agentModel.populate(matchedData, [
      { path: 'user.createdBy', select: 'name profilePicture' },
      { path: 'user.referredBy', select: 'name profilePicture' }
    ]);

    return {
      items: agents,
      total: totalCount[0]?.count ?? 0,
      page: getAgentsDto.page,
      limit: getAgentsDto.limit,
    }
  }


  /**
   * 
   * @param id 
   * @param isActive 
   * @returns 
   */
  async findOne(id: string, isActive: boolean): Promise<Agent | null> {
    let query: any = {};
    query._id = id;

    if (isActive !== undefined) {
      query.isActive = isActive;
    }
    return this.agentModel.findOne(query).populate(this.populateQuery).exec();
  }


  /**
   * 
   * @param id 
   * @param updateAgentDto 
   * @returns 
   */
  async update(id: string, updateAgentDto: UpdateAgentDto): Promise<Agent | null> {
    return this.agentModel.findOneAndUpdate(
      { _id: id },
      updateAgentDto,
      { new: true }
    ).populate(this.populateQuery).exec();
  }

  /**
   * 
   * @param id 
   * @param isActive 
   * @returns 
   */
  async updateActivate(id: string, isActive: boolean = true): Promise<Agent | null> {
    const agent = await this.agentModel.findOne({ _id: id }).exec();

    if (!agent || agent.isActive == isActive) {
      return null;
    }

    await this.userService.updateActivate(id, isActive);

    agent.isActive = isActive;
    await agent.save();

    const updatedAgent = await agent.populate(this.populateQuery);

    if (!isActive) {
      const agentDeactivatedEvent = new AgentDeactivatedEvent();
      agentDeactivatedEvent.agent = updatedAgent;
      this.eventEmitter.emit(
        Events.agentDeactivated,
        agentDeactivatedEvent
      )
    }

    return updatedAgent;
  }

  async transferClients(id: string): Promise<Agent> {
    const agent = await this.agentModel.findById(id).populate(this.populateQuery).exec();

    if (!agent) {
      throw new BadRequestException(`Agent not found`)
    }

    this.eventEmitter.emit(Events.agentClientsTransferRequest, agent.id);

    return agent;
  }

}
