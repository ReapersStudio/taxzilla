import { Body, Controller, Delete, Get, HttpException, HttpStatus, Logger, Param, ParseUUIDPipe, Post, Put, Query, Req, UseGuards } from '@nestjs/common';
import { AgentsService } from '../service/agents.service';
import { CreateAgentDto } from '../dto/create-agent.dto';
import { AuthzGuard, AuthnGuard, CustomRequest, Policies, Policy, Routes } from '@app/shared';
import { UpdateAgentDto } from '../dto/update-agent.dto';
import { GetAgentsDto } from '../dto/get-agents.dto';
import { CreateAgentForUserDto } from '../dto/create-agent-for-user.dto';

@Controller(Routes.agents)
@UseGuards(AuthnGuard)
export class AgentsController {

  constructor(private readonly agentService: AgentsService) { }

  @Post()
  @Policy(Policies.externalAgentCreateAgent)
  @UseGuards(AuthzGuard)
  async create(@Body() createAgentDto: CreateAgentDto, @Req() request: CustomRequest) {
    if (request.user == undefined) {
      throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED)
    }
    try {
      const createdAgent = await this.agentService.create(createAgentDto, request.user.username);
      return {
        message: 'Agent created successfully',
        data: createdAgent
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error creating agent',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Post('forUser')
  @Policy(Policies.externalAgentCreateAgent)
  @UseGuards(AuthzGuard)
  async createAgentForUser(@Body() createAgentForUserDto: CreateAgentForUserDto, @Req() request: CustomRequest) {
    if (request.user == undefined) {
      throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED)
    }
    try {
      const createdAgent = await this.agentService.createAgentProfileForUser(createAgentForUserDto, request.user.username);
      return {
        message: 'Agent created successfully',
        data: createdAgent
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error creating agent',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }



  @Get()
  @Policy(Policies.externalAgentViewAgents)
  @UseGuards(AuthzGuard)
  async findAll(@Query() getAgentsDto: GetAgentsDto) {
    try {
      const Agent = await this.agentService.findAll(getAgentsDto);
      return {
        message: 'Agent fetched successfully',
        data: Agent
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error fetching agent',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Get(':id')
  @Policy(Policies.externalAgentViewAgents)
  @UseGuards(AuthzGuard)
  async findOne(@Param('id', ParseUUIDPipe) id: string, @Query('isActive') isActive: boolean) {
    try {
      const agent = await this.agentService.findOne(id, isActive);
      return {
        message: 'Agent fetched successfully',
        data: agent
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error fetching Agent',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }



  @Put(':id')
  @Policy(Policies.externalAgentEditAgent)
  @UseGuards(AuthzGuard)
  async update(@Param('id', ParseUUIDPipe) id: string, @Body() updateAgentDto: UpdateAgentDto) {
    try {
      const agent = await this.agentService.update(id, updateAgentDto);
      return {
        message: 'Agent updated successfully',
        data: agent
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error updating agent', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  @Put(':id/activate')
  @Policy(Policies.externalAgentActivateAgent)
  @UseGuards(AuthzGuard)
  async activate(@Param('id', ParseUUIDPipe) id: string) {
    try {
      const activatedAgent = await this.agentService.updateActivate(id, true);

      if (activatedAgent == null) {
        throw new HttpException('Can\'t find Agent or already activated.', HttpStatus.BAD_REQUEST)
      }
      return {
        message: 'Agent activated successfully',
        data: activatedAgent
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error activating agent',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }

  @Put(':id/transfer-clients')
  @Policy(Policies.externalAgentEditAgent)
  @UseGuards(AuthzGuard)
  async transferClients(@Param('id', ParseUUIDPipe) id: string) {
    try {
      await this.agentService.transferClients(id);
      return {
        message: 'Clients transfer request received',
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error transfering clients',
        HttpStatus.INTERNAL_SERVER_ERROR
      );
    }
  }


  @Delete(':id/deactivate')
  @Policy(Policies.externalAgentDeactivateAgent)
  @UseGuards(AuthzGuard)
  async deactivate(@Param('id', ParseUUIDPipe) id: string) {
    try {
      const deletedAgent = await this.agentService.updateActivate(id, false);

      if (deletedAgent == null) {
        throw new HttpException('Can\'t find Agent or already deactivated.', HttpStatus.BAD_REQUEST)
      }

      return {
        message: 'Agent deactivated successfully',
        data: deletedAgent
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error deactivating agent',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }
}