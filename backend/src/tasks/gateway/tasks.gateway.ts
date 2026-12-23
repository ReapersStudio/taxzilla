import { HttpException, Logger, UnauthorizedException, UseFilters, UseGuards, UsePipes, ValidationPipe } from '@nestjs/common';
import { OnEvent } from '@nestjs/event-emitter';
import { ConnectedSocket, MessageBody, OnGatewayConnection, OnGatewayDisconnect, SubscribeMessage, WebSocketGateway, WebSocketServer, WsException } from '@nestjs/websockets';
import { Types } from 'mongoose';
import { Server, Socket } from 'socket.io';
import { CognitoUserPayload, DocOfEntity, Events, WSAuthnGuard } from '@app/shared';
import { Connection } from '@app/shared/model/schema/connection.schema';
import { WsBadRequestExceptionFilter } from '@app/shared/pipe/ws-exception.filter';
import { UserService } from 'src/users/service/user.service';
import { CreateTaskNoteDto } from '../dto/create-task-note.dto';
import { GetTaskByIdDto } from '../dto/get-task-by-id.dto';
import { GetTasksDto } from '../dto/get-tasks.dto';
import { UpdateTaskDto } from '../dto/update-task.dto';
import { ConnectionService } from '../service/connection.service';
import { DeactivateTaskDto } from '../dto/deactivate-task.dto';
import { TaskMessages } from '../enum/task-messages.enum';
import { UpdateTaskStatusDto } from '../dto/update-task-status.dto';
import { isMongoId } from 'class-validator';
import { DocumentModel } from 'src/documents/entities/document.schema';
import { DocumentEntityEvent } from 'src/documents/dto/document-entity.event';
import { TaskEvents } from '../dto/task.event.dto';
import { CreateTaskDto } from '../dto/create-task.dto';
import { TasksService } from '../service/tasks.service';


@WebSocketGateway({
  namespace: 'tasks', cors: {
    origin: ['http://localhost:59722', 'https://taxzilla.in', /\.taxzilla\.in$/],
  }
})
@UsePipes(new ValidationPipe({ stopAtFirstError: true, transform: true, whitelist: true }))
@UseFilters(new WsBadRequestExceptionFilter())
@UseGuards(WSAuthnGuard)
export class TasksGateway implements OnGatewayConnection, OnGatewayDisconnect {

  @WebSocketServer()
  server: Server;

  constructor(
    private readonly connectionService: ConnectionService,
    private readonly tasksService: TasksService,
    private readonly userService: UserService,
  ) { }


  /** Create a new task.
   * 
   * @param createTaskDto 
   * @param socket 
   * @returns 
   */
  @SubscribeMessage(TaskMessages.createTask)
  async create(@MessageBody() createTaskDto: CreateTaskDto, @ConnectedSocket() socket: Socket) {
    try {
      const user = socket.data.user as CognitoUserPayload;
      const task = await this.tasksService.create(createTaskDto, user.username);

      return await this.server.emit(Events.taskCreated, task);
    } catch (error) {
      Logger.error(error, JSON.stringify(createTaskDto));
      if (error instanceof HttpException) throw new WsException(error.message);
      throw new WsException('Failed to create task')
    }
  }


  /**
   * 
   * @param socket 
   * @returns 
   */
  @SubscribeMessage(TaskMessages.findAllTasks)
  async findAll(@MessageBody() getTasksDto: GetTasksDto, @ConnectedSocket() socket: Socket) {

    try {
      const user = socket.data.user as CognitoUserPayload;

      const tasks = await this.tasksService.findAll(getTasksDto, user.username);

      socket.rooms.forEach(
        async (room) => {
          if (isMongoId(room)) {
            await socket.leave(room);
          }
        }
      );

      tasks.items.forEach(
        async (task) => {
          await socket.join(task._id.toString());
        }
      );

      return this.server.to(socket.id).emit(TaskEvents.tasks, tasks);
    } catch (error) {
      Logger.error(error);
      if (error instanceof HttpException) throw new WsException(error.message);
      throw new WsException(error?.message ?? 'Failed to fetch tasks');
    }

  }


  /**
   * 
   * @param id 
   * @param socket 
   * @returns 
   */
  @SubscribeMessage(TaskMessages.findOneTask)
  async findOne(@MessageBody() getTaskByIdDto: GetTaskByIdDto, @ConnectedSocket() socket: Socket) {
    try {
      const user = socket.data.user as CognitoUserPayload;
      if (!user.username) {
        throw new Error("User ID is required.");
      }
      const task = await this.tasksService.findOne(new Types.ObjectId(getTaskByIdDto.id), user.username, getTaskByIdDto.isActive);
      await socket.join(getTaskByIdDto.id);

      return this.server.to(socket.id).emit(TaskEvents.task, task);
    } catch (error) {
      Logger.log(error)
      if (error instanceof HttpException) throw new WsException(error.message);
      throw new WsException('Failed to fetch tasks');
    }
  }


  /**
   * 
   * @param updateTaskDto 
   * @returns 
   */
  @SubscribeMessage(TaskMessages.updateTask)
  async update(@MessageBody() updateTaskDto: UpdateTaskDto, @ConnectedSocket() socket: Socket) {
    try {
      const user = socket.data.user as CognitoUserPayload;
      if (updateTaskDto.id == null) {
        throw new WsException("Task ID is required")
      }
      const updatedTask = await this.tasksService.update(new Types.ObjectId(updateTaskDto.id), updateTaskDto, user.username);

      let socketsInRoom: string[] = [];
      (await this.server.in(updateTaskDto.id).fetchSockets()).forEach((soc) => {
        socketsInRoom.push(soc.id);
      });

      if (!socketsInRoom.includes(socket.id)) {
        await socket.join(updateTaskDto.id);
      }

      return this.server.to(updateTaskDto.id).emit(Events.taskUpdated, updatedTask);
    } catch (error) {
      Logger.log(error)
      if (error instanceof HttpException) throw new WsException(error.message);
      throw new WsException('Failed to update task');
    }
  }


  @SubscribeMessage(TaskMessages.updateTaskStatus)
  async updateStatus(@MessageBody() updateTaskStatusDto: UpdateTaskStatusDto, @ConnectedSocket() socket: Socket) {

    try {
      const user = socket.data.user as CognitoUserPayload;

      if (updateTaskStatusDto.id == null) {
        throw new WsException("Task ID is required and cannot be null")
      }

      const updatedTask = await this.tasksService.updateTaskStatus(new Types.ObjectId(updateTaskStatusDto.id), updateTaskStatusDto, user.username);

      return this.server.to(updateTaskStatusDto.id).emit(Events.taskUpdated, updatedTask);
    } catch (error) {
      Logger.log(error);
      if (error instanceof HttpException) throw new WsException(error.message);
      throw new WsException('Failed to update task status');
    }
  }


  /**
   * 
   * @param createTaskNoteDto 
   * @param socket 
   * @returns 
   */
  @SubscribeMessage(TaskMessages.addNote)
  async createNote(@MessageBody() createTaskNoteDto: CreateTaskNoteDto, @ConnectedSocket() socket: Socket) {
    try {
      const user = socket.data.user as CognitoUserPayload;

      if (createTaskNoteDto.taskId == null) {
        throw new WsException("Task ID is required and cannot be null")
      }

      const updatedTask = await this.tasksService.addNote(new Types.ObjectId(createTaskNoteDto.taskId), createTaskNoteDto, user.username);

      return this.server.to(createTaskNoteDto.taskId).emit(Events.taskNoteAdded, updatedTask);
    } catch (error) {
      Logger.error(error);
      if (error instanceof HttpException) throw new WsException(error.message);
      throw new WsException('Failed to add note')
    }
  }


  /** Activate a task
   * 
   * @param id 
   * @returns 
   */
  @SubscribeMessage(TaskMessages.activateTask)
  async activate(@MessageBody() id: Types.ObjectId) {
    try {
      return await this.tasksService.updateActivate(id, true);
    } catch (error) {
      Logger.error(error);
      if (error instanceof HttpException) throw new WsException(error.message);
      throw new WsException('Failed to activate task')
    }
  }


  /** Deactivate a task
   *
   * @param id
   * @returns
   */
  @SubscribeMessage(TaskMessages.deactivateTask)
  async deactivate(@MessageBody() deactivateTaskDto: DeactivateTaskDto) {
    try {
      return await this.tasksService.updateActivate(new Types.ObjectId(deactivateTaskDto.id), false, deactivateTaskDto.reason);
    } catch (error) {
      Logger.error(error);
      if (error instanceof HttpException) throw new WsException(error.message);
      throw new WsException('Failed to activate task')
    }
  }


  /** When a fodler for task created update the folder id to task.
   * 
   * @param {DocumentModel} doc 
   */
  @OnEvent(Events.taskDocumentFolderCreated)
  async handleTaskDocumentFolderCreated(doc: DocumentModel) {
    if (doc.docOf != null) {
      if (doc.docOf.entity == DocOfEntity.tasks) {
        await this.tasksService.updateDocFolder(doc.docOf.id, doc._id);
      }
    }
  }

  /** Whena a document was approved we need to emit that event to the task listeners.
   * 
   * @param payload 
   */
  @OnEvent(Events.taskDocumentApproved)
  async handleTaskDocumentApproved(payload: DocumentEntityEvent) {
    await this.notifyTaskListenerForDoc(payload, Events.taskDocumentApproved);
  }

  @OnEvent(Events.taskDocumentRejected)
  async handleTaskDocumentRejected(payload: DocumentEntityEvent) {
    await this.notifyTaskListenerForDoc(payload, Events.taskDocumentRejected);
  }

  @OnEvent(Events.taskDocumentUploaded)
  async handleTaskDocumentUploaded(payload: DocumentEntityEvent) {
    await this.notifyTaskListenerForDoc(payload, Events.taskDocumentUploaded);
  }


  async notifyTaskListenerForDoc(payload: DocumentEntityEvent, event: string) {
    if (payload.folder.docOf != null && payload.folder.docOf.entity == DocOfEntity.tasks) {
      const taskId = payload.folder.docOf.id;

      const task = await this.tasksService.findOne(new Types.ObjectId(taskId));

      return this.server.to(taskId.toString()).emit(event, task);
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

      return this.server.to(socket.id).emit(TaskEvents.connection, true);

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