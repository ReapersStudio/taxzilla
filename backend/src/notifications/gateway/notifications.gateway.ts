import { WebSocketGateway, SubscribeMessage, MessageBody, OnGatewayConnection, OnGatewayDisconnect, WebSocketServer, ConnectedSocket, WsException } from '@nestjs/websockets';
import { NotificationsService } from '../service/notifications.service';
import { CreateNotificationDto } from '../dto/create-notification.dto';
import { CognitoUserPayload, Events, ParseObjectIdPipe, WSAuthnGuard } from '@app/shared';
import { Logger, UnauthorizedException, UseFilters, UseGuards, UsePipes, ValidationPipe } from '@nestjs/common';
import { Server, Socket } from 'socket.io';
import { Types } from 'mongoose';
import { Connection } from '@app/shared/model/schema/connection.schema';
import { ConnectionService } from 'src/tasks/service/connection.service';
import { UserService } from 'src/users/service/user.service';
import { GetNotificationsDto } from '../dto/get-notifications.dto';
import { UpdateNotificationReadDto } from '../dto/update-notification.dto';
import { WsBadRequestExceptionFilter } from '@app/shared/pipe/ws-exception.filter';
import { NotificationMessages } from '../enum/notification-messages.enum';


@WebSocketGateway({
  namespace: 'notifications', cors: {
    origin: ['http://localhost:59722', 'https://taxzilla.in', /\.taxzilla\.in$/],
  }
})
@UsePipes(new ValidationPipe({ stopAtFirstError: true, transform: true, whitelist: true }))
@UseFilters(new WsBadRequestExceptionFilter())
@UseGuards(WSAuthnGuard)
export class NotificationsGateway implements OnGatewayConnection, OnGatewayDisconnect {

  @WebSocketServer()
  private readonly server: Server;

  constructor(
    private readonly connectionService: ConnectionService,
    private readonly notificationsService: NotificationsService,
    private readonly userService: UserService,
  ) { }

  async create(@MessageBody() createNotificationDto: CreateNotificationDto) {
    return await this.notificationsService.create(createNotificationDto);
  }

  @SubscribeMessage(NotificationMessages.findAllNotifications)
  async findAll(@MessageBody() getNotificationsDto: GetNotificationsDto, @ConnectedSocket() socket: Socket) {
    try {

      const user = socket.data.user as CognitoUserPayload;
      const notifications = await this.notificationsService.findAll(user.username, getNotificationsDto);

      return this.server.to(socket.id).emit(NotificationEvents.notifications, {
        message: 'Fetched notifications',
        data: notifications
      });

    } catch (error) {
      Logger.error(error);
      throw new WsException('Failed to fetch notifications')
    }
  }


  @SubscribeMessage(NotificationMessages.findOneNotification)
  async findOne(@MessageBody('id', ParseObjectIdPipe) id: Types.ObjectId, @ConnectedSocket() socket: Socket) {
    try {
      const user = socket.data.user as CognitoUserPayload;

      const notification = await this.notificationsService.findOne(id, user.username);
      return this.server.to(socket.id).emit(NotificationEvents.notification, {
        message: 'Fetched notification',
        data: notification
      });
    } catch (error) {
      Logger.error(error);
      throw new WsException('Failed to fetch notification');
    }
  }


  @SubscribeMessage(NotificationMessages.updateNotification)
  async update(@MessageBody() updateNotificationReadDto: UpdateNotificationReadDto, @ConnectedSocket() socket: Socket) {
    try {
      const user = socket.data.user as CognitoUserPayload;

      const updatedNotification = await this.notificationsService.updateReadStatus(updateNotificationReadDto, user.username);
      return this.server.to(socket.id).emit(NotificationEvents.notificationUpdated, {
        message: 'Updated notification',
        data: updatedNotification
      });
    } catch (error) {
      Logger.error(error);
      throw new WsException('Failed to update notification.');
    }

  }



  @SubscribeMessage(NotificationMessages.markAllAsRead)
  async markAllAsRead(@ConnectedSocket() socket: Socket) {
    try {
      const user = socket.data.user as CognitoUserPayload;
      const userId = user.username;

      const updatedNotifications = await this.notificationsService.markAllAsRead(userId);
      return this.server.to(socket.id).emit(NotificationEvents.notificationMarkedAsRead, {
        message: 'Marked all as read',
        data: updatedNotifications
      });
    } catch (error) {
      Logger.error(error);
      throw new WsException('Failed to update notification.');
    }
  }



  @SubscribeMessage(NotificationMessages.unreadCount)
  async unreadCount(@ConnectedSocket() socket: Socket) {
    try {
      const user = socket.data.user as CognitoUserPayload;
      const userId = user.username;

      const unreadCount = await this.notificationsService.unreadNotificationsCount(userId);
      return this.server.to(socket.id).emit(NotificationEvents.notificationUnreadCount, {
        message: 'Fetched Unread Count',
        data: unreadCount
      });
    } catch (error) {
      Logger.error(error);
      throw new WsException('Failed to fetch unread count');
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
      const unreadNotifications = await this.notificationsService.unreadNotificationsCount(payload.username);
      return this.server.to(socket.id).emit(NotificationEvents.connection, {
        message: 'Connected', data: { unreadNotifications }
      });

    } catch (error) {
      Logger.error(error);
      return this.disconnect(socket, error);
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
  private disconnect(socket: Socket, error?: any) {
    socket.emit(Events.exception, error || new UnauthorizedException());
    socket.disconnect();
  }

}



export class NotificationEvents {
  static readonly connection: string = 'connection';
  static readonly notifications: string = 'notifications';
  static readonly notification: string = 'notification';
  static readonly notificationUpdated: string = 'notification.updated';
  static readonly notificationMarkedAsRead: string = 'notification.markedAsRead';
  static readonly notificationUnreadCount: string = 'notification.unreadCount';
}
