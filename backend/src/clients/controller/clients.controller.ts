import { Controller, Get, Post, Body, Param, Delete, UseGuards, Req, HttpException, HttpStatus, Query, Put, Logger, ParseUUIDPipe } from '@nestjs/common';
import { AuthzGuard, AuthnGuard, CustomRequest, Policies, Policy, Routes } from '@app/shared';
import { GetAccountsDto } from 'src/accounts/dto/get-accounts.dto';
import { CreateClientDto } from '../dto/create-client.dto';
import { UpdateClientDto } from '../dto/update-client.dto';
import { GetClientsDto } from '../dto/get-clients.dto';
import { ClientsService } from '../service/clients.service';
import { CreateClientForUserDto } from '../dto/create-client-for-user.dto';
import { GetAnalyticsOfClientsByAgentDto } from '../dto/get-analytics-of-clients-by-agent.dto';
import { ClientAnalyticsService } from '../service/client-analytics.service';
import { GetAnalyticsOfClientsByAgentsDto } from '../dto/get-analytics-of-clients-by-agents.dto';

@Controller(Routes.clients)
@UseGuards(AuthnGuard)
export class ClientsController {

  constructor(private readonly clientsService: ClientsService,
    private readonly clientAnalyticsService: ClientAnalyticsService
  ) { }


  @Post()
  @Policy(Policies.clientsClientCreateClient)
  @UseGuards(AuthzGuard)
  async create(@Body() createClientDto: CreateClientDto, @Req() request: CustomRequest) {
    if (request.user == undefined) {
      throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED)
    }
    try {
      const createdClient = await this.clientsService.create(createClientDto, request.user.username);
      return {
        message: 'Client created successfully',
        data: createdClient
      }
    } catch (error) {
      Logger.error(error)
      if (error instanceof HttpException) throw error;

      throw new HttpException(
        error.message ?? 'Error creating client',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Post('forUser')
  @Policy(Policies.clientsClientCreateClient)
  @UseGuards(AuthzGuard)
  async createClientForUser(@Body() createClientForUserDto: CreateClientForUserDto, @Req() request: CustomRequest) {
    if (request.user == undefined) {
      throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED)
    }
    try {
      const createdClient = await this.clientsService.createClientForUser(createClientForUserDto, request.user.username);
      return {
        message: 'Client created successfully',
        data: createdClient
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error creating client',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Get()
  @Policy(Policies.clientsClientViewClients)
  @UseGuards(AuthzGuard)
  async findAll(@Query() getClientsDto: GetClientsDto) {
    try {
      const clients = await this.clientsService.findAll(getClientsDto);
      return {
        message: 'clients fetched successfully',
        data: clients
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error fetching clients',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Get(':id')
  @Policy(Policies.clientsClientViewClients)
  @UseGuards(AuthzGuard)
  async findOne(@Param('id', ParseUUIDPipe) id: string, @Query('isActive') isActive: boolean) {
    try {
      const clients = await this.clientsService.findOne(id, isActive);
      return {
        message: 'client fetched successfully',
        data: clients
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error fetching client ',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Get(':id/accounts')
  async findAccountsOfClient(@Param('id', ParseUUIDPipe) id: string, @Query() getAccountsDto: GetAccountsDto) {
    try {
      const accounts = await this.clientsService.findAccountsOfClient(id, getAccountsDto);
      return {
        message: 'client fetched successfully',
        data: accounts
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error fetching client',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }
  @Get('analytics/acquisitions-of-agents')
  async getAcquisitionsOfAgents(@Query() getAnalyticsOfClientsByAgentDto: GetAnalyticsOfClientsByAgentsDto) {
    try {
      const agents = await this.clientAnalyticsService.getAnalyticsOfClientsByAgents(getAnalyticsOfClientsByAgentDto);
      return {
        message: `Clients Acquisition fetched Successfully`,
        data: agents
      }
    } catch (error) {
      Logger.error(error);

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? `Error in fetching  client acquisition`,
        HttpStatus.INTERNAL_SERVER_ERROR
      );
    }
  }

  @Get('analytics/acquisitions-of-agent')
  async getAcquisitionsOfAgent(@Query() getAnalyticsOfClientsByAgentDto: GetAnalyticsOfClientsByAgentDto) {
    try {
      const agent = await this.clientAnalyticsService.getAnalyticsOfClientsByAgent(getAnalyticsOfClientsByAgentDto);
      return {
        message: 'Client Acquisition fetched successfully',
        data: agent
      }
    } catch (error) {
      Logger.error(error);

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? `Error fetching client acquisition`,
        HttpStatus.INTERNAL_SERVER_ERROR
      );
    }
  }

  @Put(':id')
  @Policy(Policies.clientsClientEditClient)
  @UseGuards(AuthzGuard)
  async update(@Param('id', ParseUUIDPipe) id: string, @Body() updateClientDto: UpdateClientDto, @Req() request: CustomRequest) {
    try {
      if (!request.user) {
        throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED)
      }
      const client = await this.clientsService.update(id, updateClientDto, request.user.username);
      return {
        message: 'Client updated successfully.',
        data: client
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error updating Client', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  @Put(':id/activate')
  @Policy(Policies.clientsClientActivateClient)
  @UseGuards(AuthzGuard)
  async activate(@Param('id', ParseUUIDPipe) id: string) {
    try {
      const activatedClient = await this.clientsService.updateActivate(id, true);

      if (activatedClient == null) {
        throw new HttpException('Can\'t find client or already activated.', HttpStatus.BAD_REQUEST)
      }
      return {
        message: 'Client activated successfully',
        data: activatedClient
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error activate clients',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }

  @Put(':id/transfer')
  async transferManagedBy(@Param('id', ParseUUIDPipe) id: string) {
    try {
      const client = await this.clientsService.transferManagedBy(id);
      return {
        message: "Client transfer successfully",
        data: client,
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error transfer in clients',
        HttpStatus.INTERNAL_SERVER_ERROR
      )

    }
  }


  @Delete(':id/deactivate')
  @Policy(Policies.clientsClientDeactivateClient)
  @UseGuards(AuthzGuard)
  async deactivate(@Param('id', ParseUUIDPipe) id: string) {
    try {
      const deletedclient = await this.clientsService.updateActivate(id, false);

      if (deletedclient == null) {
        throw new HttpException('Can\'t find client or already deactivated.', HttpStatus.BAD_REQUEST)
      }
      return {
        message: 'Client deactivated successfully',
        data: deletedclient
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error deactivating clients', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }
}
