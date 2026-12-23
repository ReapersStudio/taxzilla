import { forwardRef, Inject, Injectable, Logger } from '@nestjs/common';
import { CreateNotificationDto } from '../dto/create-notification.dto';
import { InjectModel } from '@nestjs/mongoose';
import { Collections, Events, PaginationResponse, Policies } from '@app/shared';
import { Model, Types } from 'mongoose';
import { GetNotificationsDto } from '../dto/get-notifications.dto';
import { UpdateNotificationReadDto } from '../dto/update-notification.dto';
import { EventEmitter2, OnEvent } from '@nestjs/event-emitter';
import { UserAppInstanceService } from 'src/users/service/user-app-instance.service';
import { EmployeePermissionService } from 'src/employees/service/employee-permission.service';
import { NotificationModule } from '@app/shared/model/enum/notification-module.enum';
import { ServiceRejectedEventDto } from 'src/services/dto/service-rejected-event.dto';
import { FirebaseMessagingService, FirebaseNotification } from '@app/firebase';
import { User } from 'src/users/entities/user.schema';
import { PopulatedEnquiry } from 'src/enquiries/entities/enquiry.schema';
import { Service } from 'src/services/entities/service.schema';
import { Notification } from '../entities/notification.schema';
import { Task } from 'src/tasks/entities/task.schema';
import { Job } from 'src/jobs/entities/schema/job.schema';
import * as JSONBig from "json-bigint";

@Injectable()
export class NotificationsService {

  constructor(
    @InjectModel(Collections.notifications) private readonly notificationModel: Model<Notification>,
    @Inject(EmployeePermissionService) private readonly employeePermissionService: EmployeePermissionService,
    @Inject(forwardRef(() => UserAppInstanceService)) private readonly userAppInstanceService: UserAppInstanceService,
    private readonly firebaseService: FirebaseMessagingService,
    private readonly events: EventEmitter2
  ) { }

  async create(createNotificationDto: CreateNotificationDto): Promise<Notification> {
    Logger.log(JSONBig.stringify(createNotificationDto), "DTo");
    const createdNotification = new this.notificationModel(createNotificationDto);
    await createdNotification.save();
    this.events.emit(Events.notificationCreated, createdNotification);
    return createdNotification;
  }

  async findAll(uid: string, getNotificationsDto: GetNotificationsDto): Promise<PaginationResponse<Notification[]>> {

    let query: any = {
      uid
    }

    if (getNotificationsDto.isRead != null) {
      query['read.isRead'] = getNotificationsDto.isRead;
    }

    let sort: any = {};
    sort[getNotificationsDto.sortBy] = getNotificationsDto.sortOrder;

    const notifications = await this.notificationModel.find(query).collation({ locale: "en" })
      .sort(sort)
      .skip((getNotificationsDto.page - 1) * getNotificationsDto.limit)
      .limit(getNotificationsDto.limit);

    const totalCounts = await this.notificationModel.countDocuments(query);

    return {
      items: notifications,
      total: totalCounts,
      page: getNotificationsDto.page,
      limit: getNotificationsDto.limit
    }

  }

  async findOne(id: Types.ObjectId, userId: string): Promise<Notification | null> {
    const notification = await this.notificationModel.findOne({ _id: id, uid: userId });

    return notification;
  }


  async unreadNotificationsCount(userId: string): Promise<number> {
    return await this.notificationModel.find({ uid: userId, 'read.isRead': { $ne: true } }).countDocuments();
  }


  async updateReadStatus(updateNotificationReadDto: UpdateNotificationReadDto, userId: string): Promise<Notification | null> {
    const updatedNotification = await this.notificationModel.findOneAndUpdate({ _id: new Types.ObjectId(updateNotificationReadDto.notificationId), uid: userId }, {
      read: {
        isRead: updateNotificationReadDto.isRead,
        readAt: new Date()
      }
    }, { new: true });
    return updatedNotification;
  }


  async markAllAsRead(userId: string): Promise<boolean> {
    const updatedNotifications = await this.notificationModel.updateMany({ uid: userId }, {
      read: {
        isRead: true,
        readAt: new Date()
      }
    });
    return updatedNotifications.modifiedCount > 0;
  }


  @OnEvent(Events.notificationCreated)
  async handleNotificationCreate(notification: Notification) {
    const userAppInstance = await this.userAppInstanceService.findOne(notification.uid);

    if (userAppInstance == null) {
      Logger.log("User App Instance not found to send notification.");
      return;
    }

    let messageIds = [];

    for (let instance of userAppInstance.instances) {
      try {
        let firebaseNotification: FirebaseNotification = new FirebaseNotification();
        firebaseNotification.title = notification.title;
        firebaseNotification.body = notification.body;
        firebaseNotification.data = notification.data;
        firebaseNotification.channelId = notification.channelId;
        firebaseNotification.clickAction = notification.clickAction;
        firebaseNotification.image = notification.image;
        const messageId = await this.firebaseService.sendNotification(instance.fcmToken, firebaseNotification);
        messageIds.push(messageId);
      } catch (error) {
        // TODO: handle token expiry
        Logger.error(error)
      }
    }

    await this.notificationModel.updateOne({ _id: notification._id }, { $set: { messageIds: messageIds } });

  }


  @OnEvent(Events.enquiryCreated)
  async handleEnquiryCreated(enquiry: PopulatedEnquiry) {
    if (enquiry.assignedTo._id == enquiry.createdBy._id) return;

    const createNotificationDto: CreateNotificationDto = new CreateNotificationDto();
    createNotificationDto.uid = enquiry.assignedTo._id;
    createNotificationDto.title = `🚨 New Enquiry assigned to you.`;
    createNotificationDto.body = `Enquiry: ${enquiry.enquiryId ?? ""}`;
    createNotificationDto.data = enquiry;
    createNotificationDto.module = NotificationModule.enquiry;
    createNotificationDto.event = Events.enquiryCreated;
    await this.create(createNotificationDto);
  }


  @OnEvent(Events.serviceCreated)
  async handleServiceCreatedEvent(service: Service) {
    if (!service.isApproved) {
      const employees = await this.employeePermissionService.getUsersByPermission(Policies.servicesServiceApproveService);
      for (const employee of employees) {
        const createNotificationDto: CreateNotificationDto = new CreateNotificationDto();
        createNotificationDto.uid = employee._id;
        createNotificationDto.title = `🚨 New service is pending for approval.`;
        createNotificationDto.body = `${service.name}`;
        createNotificationDto.data = service;
        createNotificationDto.module = NotificationModule.service;
        createNotificationDto.event = Events.serviceCreated;
        await this.create(createNotificationDto);
      }
    } else {
      Logger.log('Approved Service while creating.');
    }
  }


  @OnEvent(Events.serviceApproved)
  async handleServiceApprovedEvent(service: Service) {

    if (service.createdBy == null || service.createdBy == undefined) {
      Logger.log('Created By info not found in service.', service._id);
      return;
    }

    const createNotificationDto: CreateNotificationDto = new CreateNotificationDto();
    createNotificationDto.uid = service.createdBy;
    createNotificationDto.title = `✅ Service was approved.`;
    createNotificationDto.body = `${service.name}`;
    createNotificationDto.data = service;
    createNotificationDto.module = NotificationModule.service;
    createNotificationDto.event = Events.serviceApproved;
    await this.create(createNotificationDto);
  }


  @OnEvent(Events.serviceRejected)
  async handleServiceRejectedEvent(serviceRejectedEventDto: ServiceRejectedEventDto) {

    if (serviceRejectedEventDto.service.createdBy == null || serviceRejectedEventDto.service.createdBy == undefined) {
      Logger.log('Created By info not found in service.', serviceRejectedEventDto.service._id);
      return;
    }

    const createNotificationDto: CreateNotificationDto = new CreateNotificationDto();
    createNotificationDto.uid = serviceRejectedEventDto.service.createdBy;
    createNotificationDto.title = `❌ Service was rejected.`;
    createNotificationDto.body = `${serviceRejectedEventDto.service.name}`;
    createNotificationDto.data = serviceRejectedEventDto.service;
    createNotificationDto.module = NotificationModule.service;
    createNotificationDto.event = Events.serviceRejected;
    await this.create(createNotificationDto);
  }


  @OnEvent(Events.jobCreated)
  async handleJobCreated(payload: Job) {

    if ((payload.assignedTo?.length ?? 0) == 0) {
      Logger.log("No one was assigned to the job. ", payload._id);
      return;
    }

    const uidsToNotify = new Set<string>();

    for (const assignedUser of payload.assignedTo) {
      const userId = getUserId(assignedUser);
      if (userId) uidsToNotify.add(userId);
    }

    const croId = getUserId(payload.cro);
    if (croId) uidsToNotify.add(croId);

    const createdById = getUserId(payload.createdBy);
    if (createdById) {
      uidsToNotify.delete(createdById);
    }

    if (uidsToNotify.size === 0) {
      Logger.log("No one was assigned to the job. ", payload._id);
      return;
    }

    const createNotificationDto: CreateNotificationDto = new CreateNotificationDto();
    createNotificationDto.title = `🚨 New Job assigned to you.`;
    createNotificationDto.body = `${payload.jobId ?? ""} - ${payload.name ?? ""}`;
    createNotificationDto.data = payload;
    createNotificationDto.module = NotificationModule.ongoingJobs;
    createNotificationDto.event = Events.jobCreated;

    for (const uid of uidsToNotify) {
      createNotificationDto.uid = uid;
      await this.create(createNotificationDto);
    }
  }

  @OnEvent(Events.taskCreated)
  async handleTaskCreated(payload: Task) {
    const createNotificationDto: CreateNotificationDto = new CreateNotificationDto();
    if ((payload.assignedTo?.length ?? 0) == 0) {
      Logger.log("No one was assigned to the task. ", payload._id);
      return;
    }

    createNotificationDto.uid = payload.assignedTo[0];
    createNotificationDto.title = `🚨 New Task assigned to you.`;
    createNotificationDto.body = `${payload.taskId ?? ""} - ${payload.name ?? ""}`;
    createNotificationDto.data = payload;
    createNotificationDto.module = NotificationModule.tasks;
    createNotificationDto.event = Events.taskCreated;
    await this.create(createNotificationDto);
  }

}



/**
 * Extracts a user ID from a user object or string.
 * 
 * @param user - The user data which can be either a string ID or an object containing an _id field
 * @returns The user ID as a string, or null if the user ID cannot be extracted
 * 
 * @example
 * ```typescript
 * // With string input
 * getUserId('user123'); // returns 'user123'
 * 
 * // With object input
 * getUserId({ _id: ObjectId('...') }); // returns '_id as string'
 * 
 * // With invalid input
 * getUserId(null); // returns null
 * ```
 */
const getUserId = (user: any): string | null => {
  if (typeof user === 'string') return user;
  if (typeof user === 'object' && user?._id) return user._id.toString();
  return null;
};
