import { HttpException, Logger, UnauthorizedException, UseFilters, UseGuards, UsePipes, ValidationPipe } from '@nestjs/common';
import { OnEvent } from '@nestjs/event-emitter';
import { ConnectedSocket, MessageBody, OnGatewayConnection, OnGatewayDisconnect, SubscribeMessage, WebSocketGateway, WebSocketServer, WsException } from '@nestjs/websockets';
import { Types } from 'mongoose';
import { Server, Socket } from 'socket.io';
import { CognitoUserPayload, DocOfEntity, Events, WSAuthnGuard } from '@app/shared';
import { Connection } from '@app/shared/model/schema/connection.schema';
import { WsBadRequestExceptionFilter } from '@app/shared/pipe/ws-exception.filter';
import { UserService } from 'src/users/service/user.service';
import { CreateJobNoteDto } from '../dto/create-job-note.dto';
import { CreateJobDto } from '../dto/create-job.dto';
import { GetJobByIdDto } from '../dto/get-job-by-id.dto';
import { GetJobsDto } from '../dto/get-jobs.dto';
import { UpdateJobDto } from '../dto/update-job.dto';
import { ConnectionService } from '../../tasks/service/connection.service';
import { JobMessages } from '../entities/enum/job-messages.enum';
import { isMongoId } from 'class-validator';
import { DocumentEntityEvent } from 'src/documents/dto/document-entity.event';
import { JobEvents } from '../entities/job.event';
import { JobsService } from '../service/jobs.service';
import { UpdateJobStatusDto } from '../dto/update-job-status.dto';
import { DeactivateJobDto } from '../dto/deactivate-job.dto';
import { CancelJobDto } from '../dto/cancel-job.dto';


@WebSocketGateway({
  namespace: 'jobs', cors: {
    origin: ['http://localhost:59722', 'https://taxzilla.in', /\.taxzilla\.in$/],
  }
})
@UsePipes(new ValidationPipe({ stopAtFirstError: true, transform: true, whitelist: true }))
@UseFilters(new WsBadRequestExceptionFilter())
@UseGuards(WSAuthnGuard)
export class JobsGateway implements OnGatewayConnection, OnGatewayDisconnect {

  @WebSocketServer()
  server: Server;

  constructor(
    private readonly connectionService: ConnectionService,
    private readonly jobsService: JobsService,
    private readonly userService: UserService,
  ) { }


  /** Create a new job. 
   * 
   * @param createJobDto 
   * @param socket 
   * @returns 
   */
  @SubscribeMessage(JobMessages.createJob)
  async create(@MessageBody() createJobDto: CreateJobDto, @ConnectedSocket() socket: Socket) {
    try {
      const user = socket.data.user as CognitoUserPayload;

      const job = await this.jobsService.create(createJobDto, user.username);
      return await this.server.emit(Events.jobCreated, job);
    } catch (error) {
      Logger.error(error, JSON.stringify(createJobDto));
      if (error instanceof HttpException) throw new WsException(error.message);
      throw new WsException('Failed to create job')
    }
  }


  /**
   * 
   * @param socket 
   * @returns 
   */
  @SubscribeMessage(JobMessages.findAllJobs)
  async findAll(@MessageBody() getJobsDto: GetJobsDto, @ConnectedSocket() socket: Socket) {

    try {
      const user = socket.data.user as CognitoUserPayload;

      Logger.log(`Fetching jobs for user: ${user.username} with filters: ${JSON.stringify(getJobsDto)}`);

      const jobs = await this.jobsService.findAll(getJobsDto, user.username);

      socket.rooms.forEach(
        async (room) => {
          if (isMongoId(room)) {
            await socket.leave(room);
          }
        }
      );

      jobs.items.forEach(
        async (job) => {
          await socket.join(job._id.toString());
        }
      );

      return this.server.to(socket.id).emit(JobEvents.jobs, jobs);
    } catch (error) {
      Logger.error(error);
      if (error instanceof HttpException) throw new WsException(error.message);
      throw new WsException(error?.message ?? 'Failed to fetch jobs');
    }

  }


  /**
   * 
   * @param id 
   * @param socket 
   * @returns 
   */
  @SubscribeMessage(JobMessages.findOneJob)
  async findOne(@MessageBody() getJobByIdDto: GetJobByIdDto, @ConnectedSocket() socket: Socket) {
    try {
      const user = socket.data.user as CognitoUserPayload;
      if (!user.username) {
        throw new Error("User ID is required.");
      }
      const job = await this.jobsService.findOne(new Types.ObjectId(getJobByIdDto.id), user.username);
      await socket.join(getJobByIdDto.id);

      return this.server.to(socket.id).emit(JobEvents.job, job);

    } catch (error) {
      Logger.error(error);
      if (error instanceof HttpException) throw new WsException(error.message);
      throw new WsException(error?.message ?? 'Failed to fetch jobs');
    }
  }


  /**
   * 
   * @param updateJobDto 
   * @returns 
   */
  @SubscribeMessage(JobMessages.updateJob)
  async update(@MessageBody() updateJobDto: UpdateJobDto, @ConnectedSocket() socket: Socket) {
    try {

      const user = socket.data.user as CognitoUserPayload;

      const updatedJob = await this.jobsService.update(new Types.ObjectId(updateJobDto.id), updateJobDto, user.username);

      let socketsInRoom: string[] = [];
      (await this.server.in(updateJobDto.id).fetchSockets()).forEach((soc) => {
        socketsInRoom.push(soc.id);
      });

      if (!socketsInRoom.includes(socket.id)) {
        await socket.join(updateJobDto.id);
      }

      return this.server.to(updateJobDto.id).emit(Events.jobUpdated, updatedJob);
    } catch (error) {
      Logger.error(error);
      if (error instanceof HttpException) {
        throw new WsException(error.message);
      }
      throw new WsException('Failed to update job');
    }

  }


  @SubscribeMessage(JobMessages.updateJobStatus)
  async updateStatus(@MessageBody() updateJobStatusDto: UpdateJobStatusDto, @ConnectedSocket() socket: Socket) {

    try {
      const user = socket.data.user as CognitoUserPayload;

      const updatedJob = await this.jobsService.updateJobStatus(new Types.ObjectId(updateJobStatusDto.id), updateJobStatusDto, user.username);

      return this.server.to(updateJobStatusDto.id).emit(Events.jobUpdated, updatedJob);
    } catch (error) {
      Logger.log(error);
      if (error instanceof HttpException) {
        throw new WsException(error.message);
      }
      throw new WsException('Failed to update job status');
    }
  }

  /** Cancel a job.
   * 
   * @param cancelJobDto {@link CancelJobDto}
   * @param socket 
   * @returns 
   */
  @SubscribeMessage(JobMessages.cancelJob)
  async cancelJob(@MessageBody() cancelJobDto: CancelJobDto, @ConnectedSocket() socket: Socket) {
    try {
      const user = socket.data.user as CognitoUserPayload;
      const updatedJob = await this.jobsService.cancelJob(new Types.ObjectId(cancelJobDto.jobId), cancelJobDto.reason, user.username);
      return this.server.to(cancelJobDto.jobId).emit(Events.jobUpdated, updatedJob);
    } catch (error) {
      Logger.error(error);
      if (error instanceof HttpException) {
        throw new WsException(error.message);
      }
      throw new WsException('Failed to cancel job');
    }
  }


  /**
   * 
   * @param createJobNoteDto 
   * @param socket 
   * @returns 
   */
  @SubscribeMessage(JobMessages.addNote)
  async createNote(@MessageBody() createJobNoteDto: CreateJobNoteDto, @ConnectedSocket() socket: Socket) {
    try {
      const user = socket.data.user as CognitoUserPayload;

      const updatedJob = await this.jobsService.addNote(new Types.ObjectId(createJobNoteDto.jobId), createJobNoteDto.note, user.username);

      return this.server.to(createJobNoteDto.jobId).emit(Events.jobNoteAdded, updatedJob);
    } catch (error) {
      Logger.error(error);
      if (error instanceof HttpException) throw new WsException(error.message);
      throw new WsException('Failed to add note')
    }
  }


  /** Activate a job
   * 
   * @param id 
   * @returns 
   */
  @SubscribeMessage(JobMessages.activateJob)
  async activate(@MessageBody() id: Types.ObjectId) {
    try {
      return await this.jobsService.updateActivate(id, true);
    } catch (error) {
      if (error instanceof HttpException) throw new WsException(error.message);
      throw new WsException('Failed to activate job')
    }
  }


  /** Deactivate a job
   *
   * @param id
   * @returns
   */
  @SubscribeMessage(JobMessages.deactivateJob)
  async deactivate(@MessageBody() deactivateJobDto: DeactivateJobDto) {
    try {
      return await this.jobsService.updateActivate(new Types.ObjectId(deactivateJobDto.id), false, deactivateJobDto.reason);
    } catch (error) {
      if (error instanceof HttpException) throw new WsException(error.message);
      throw new WsException('Failed to deactivate job')
    }
  }


  /** Whena a document was approved we need to emit that event to the job listeners.
   * 
   * @param payload 
   */
  @OnEvent(Events.jobDocumentApproved)
  async handleJobDocumentApproved(payload: DocumentEntityEvent) {
    await this.notifyJobListenerForDoc(payload, Events.jobDocumentApproved);
  }

  @OnEvent(Events.jobDocumentRejected)
  async handleJobDocumentRejected(payload: DocumentEntityEvent) {
    await this.notifyJobListenerForDoc(payload, Events.jobDocumentRejected);
  }

  @OnEvent(Events.jobDocumentUploaded)
  async handleJobDocumentUploaded(payload: DocumentEntityEvent) {
    await this.notifyJobListenerForDoc(payload, Events.jobDocumentUploaded);
  }


  async notifyJobListenerForDoc(payload: DocumentEntityEvent, event: string) {
    if (payload.folder.docOf != null && payload.folder.docOf.entity == DocOfEntity.jobs) {
      const jobId = payload.folder.docOf.id;

      const job = await this.jobsService.findOne(new Types.ObjectId(jobId));

      return this.server.to(jobId.toString()).emit(event, job);
    }
  }




  /** Handle a new connection.
   * 
   * Check for user authentication and save connection.
   * 
   * @param socket 
   * @returns 
   */
  async handleConnection(socket: Socket) {
    try {
      const payload = await WSAuthnGuard.validateToken(socket);

      const user = await this.userService.findOne(payload.username, true);

      if (!user) {
        return this.disconnect(socket);
      }

      let connection: Connection = new Connection()
      connection.socketId = socket.id;
      connection.connectedUser = user._id;

      await this.connectionService.create(connection);

      return this.server.to(socket.id).emit(JobEvents.connection, true);

    } catch (error) {
      Logger.error(error);
      return this.disconnect(socket);
    }
  }


  /** Handle disconnection event by removing user connection.
   * 
   * @param socket 
   */
  async handleDisconnect(socket: Socket) {
    await this.connectionService.deleteBySocketId(socket.id);
    socket.disconnect();
  }


  /** Disconnect the given socket and throw unauthorized exception.
   * 
   * @param socket 
   */
  private disconnect(socket: Socket) {
    socket.emit(Events.exception, new UnauthorizedException());
    socket.disconnect();
  }

}