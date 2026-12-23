import { BadRequestException, HttpException, HttpStatus, Inject, Injectable, Logger, UnauthorizedException } from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { Model, Types } from 'mongoose';
import { Collections, currentFYPeriod, Events, TaskRepeatType, Note, PaginationResponse, Policies, SortOrder } from '@app/shared';
import { EventEmitter2, OnEvent } from '@nestjs/event-emitter';
import { DateTime } from 'luxon';
import { RecurrenceHelper } from '../../utils/service/recurrence-helper';
import { Cron, CronExpression } from '@nestjs/schedule';
import { TaskStatus } from '../enum/task-status.enum';
import { EmployeesService } from 'src/employees/service/employees.service';
import { Task } from '../entities/task.schema';
import { CreateTaskDto } from '../dto/create-task.dto';
import { EmployeeDeactivatedEventDto } from 'src/employees/dto/employee-deactivated-event.dto';
import { ConfigsService } from 'src/configs/service/configs.service';
import { GetTasksDto, TaskSortBy } from '../dto/get-tasks.dto';
import { EmployeePermissionService } from 'src/employees/service/employee-permission.service';
import { delay } from 'rxjs';
import { UpdateTaskDto } from '../dto/update-task.dto';
import { UpdateTaskStatusDto } from '../dto/update-task-status.dto';
import { CreateTaskNoteDto } from '../dto/create-task-note.dto';

@Injectable()
export class TasksService {

    private readonly populateQuery = [
        { path: 'assignedTo', select: 'name profilePicture' },
        { path: 'reportingTo', select: 'name profilePicture' },
        { path: 'createdBy', select: 'name profilePicture' },
        {
            path: 'notes', populate: {
                path: 'by', select: 'name profilePicture'
            }
        }
    ];

    private readonly detailedPopulateQuery = [
        { path: 'assignedTo', select: 'name profilePicture' },
        { path: 'reportingTo', select: 'name profilePicture' },
        { path: 'createdBy', select: 'name profilePicture' },
        {
            path: 'notes', populate: {
                path: 'by', select: 'name profilePicture'
            }
        }
    ];

    constructor(
        @InjectModel(Collections.tasks) private readonly taskModel: Model<Task>,
        @Inject(ConfigsService) private readonly configsService: ConfigsService,
        @Inject(EmployeesService) private readonly employeesService: EmployeesService,
        @Inject(EmployeePermissionService) private readonly employeePermissionService: EmployeePermissionService,
        private readonly eventEmitter: EventEmitter2,
    ) { }


    /** Create a new Task
     * 
     * @param createTaskDto 
     * @param username 
     * @returns 
     */
    async create(createTaskDto: CreateTaskDto, username: string): Promise<Task> {

        try {

            createTaskDto.createdBy = username;

            const creatingEmployee = await this.employeesService.findOne(username, true);

            if (creatingEmployee) {
                createTaskDto.branch = creatingEmployee.branch?._id.toString();
            }

            if (!createTaskDto.name) {
                throw new HttpException('Name is required', HttpStatus.BAD_REQUEST);
            }
            if (!createTaskDto.repeatType) {
                throw new HttpException('Repeat type required', HttpStatus.BAD_REQUEST);
            }
            const task = new this.taskModel(createTaskDto);
            const currentTime = DateTime.now().toJSDate();

            if (!task.parent) {
                const currentFY = currentFYPeriod();

                const configs = await this.configsService.fetch(['tasksPrefix']);
                let tasksPrefix = configs?.tasksPrefix ?? "TASK-";

                // Count existing tasks to generate the new taskId
                const totalTasks = await this.taskModel.countDocuments({
                    createdAt: { $gte: currentFY.start, $lt: currentFY.end },
                    parent: null,
                    taskId: { $ne: null }
                });
                const taskId = tasksPrefix + (totalTasks + 1).toString().padStart(6, '0');
                task.taskId = taskId;
            }

            const startAt = task.startAt ? DateTime.fromJSDate(task.startAt) : DateTime.now();
            task.status = TaskStatus.pending;
            task.startAt = currentTime;

            if (task.repeatType == TaskRepeatType.once) {
                task.dueAt = createTaskDto.dueAt ?? Date.now();
            }
            else if (task.repeatType == TaskRepeatType.recurring) {

                if (!task.recurrence) {
                    throw new HttpException('Recurrence is required for recurring tasks', HttpStatus.BAD_REQUEST);
                }

                let currentOurrence = RecurrenceHelper.getCurrentOccurrence(task.recurrence, startAt)

                task.startAt = currentOurrence.toJSDate();
                if (task.startAt > currentTime) {
                    task.status = TaskStatus.pending;
                }


                let nextOccurrence = RecurrenceHelper.getNextOccurrence(task.recurrence, currentOurrence);
                task.nextOccurrence = nextOccurrence.toJSDate();
                task.dueAt = createTaskDto.dueAt ?? (task.dueRecurrence ? RecurrenceHelper.generateDueDate(task.dueRecurrence, startAt).toJSDate() : task.startAt);
            }

            await task.save();

            this.eventEmitter.emit(Events.taskCreated, task);

            const populatedTask = await task.populate(this.populateQuery);

            return populatedTask;

        }
        catch (error) {
            if (error.code == 11000) {
                throw new BadRequestException('Task ID already exists');
            }
            throw new BadRequestException(error.message);
        }
    }


    /** Find all tasks.
     * 
     * @param getTasksDto 
     * @returns 
     */
    async findAll(getTasksDto: GetTasksDto, userId: string): Promise<PaginationResponse<Task[]>> {

        let query: any = {};

        query.parent = getTasksDto.parent ? new Types.ObjectId(getTasksDto.parent) : null;
        if (getTasksDto.taskId) query.taskId = new RegExp(getTasksDto.taskId, 'i');
        if (getTasksDto.status) query.status = { $in: getTasksDto.status };
        if (getTasksDto.service) query.service = { $in: getTasksDto.service.map(id => new Types.ObjectId(id)) };
        if (getTasksDto.isActive != undefined) query.isActive = getTasksDto.isActive;
        if (getTasksDto.startBefore) query.startAt = { $lte: new Date(getTasksDto.startBefore) };
        if (getTasksDto.endBefore) query.dueAt = { $lte: new Date(getTasksDto.endBefore) };
        if (getTasksDto.dueAtFrom || getTasksDto.dueAtTo) {
            let dueAtQuery: any = {};
            if (getTasksDto.dueAtFrom) dueAtQuery.$gte = new Date(getTasksDto.dueAtFrom);
            if (getTasksDto.dueAtTo) dueAtQuery.$lte = new Date(getTasksDto.dueAtTo);
            query.dueAt = dueAtQuery;
        }

        const canViewAllTasks = await this.employeePermissionService.getPermission(userId, Policies.workTaskViewAllTasks);

        if (!canViewAllTasks) {
            const canViewOwnTask = await this.employeePermissionService.getPermission(userId, Policies.workTaskViewOwnTasks);
            if (!canViewOwnTask) {
                throw new Error('You are not authorized to view tasks');
            }
            query.$or = [{ reportingTo: userId }, { assignedTo: userId }];
        } else {
            if (getTasksDto.assignedTo) query.assignedTo = { $in: getTasksDto.assignedTo };
            if (getTasksDto.reportingTo) query.reportingTo = { $in: getTasksDto.reportingTo };
        }

        let taskMatchPipeline = [
            {
                $match: query
            }
        ]

        let pagenatedAggregationPipeline: any = [
            ...taskMatchPipeline
        ];

        const sort = {
            [`${getTasksDto.sortBy}`]: getTasksDto.sortOrder == SortOrder.asc ? 1 : -1
        };

        if (getTasksDto.sortBy == TaskSortBy.assignedTo) {
            pagenatedAggregationPipeline.push({
                $lookup: {
                    from: Collections.users,
                    localField: 'assignedTo',
                    foreignField: '_id',
                    as: 'assignedTo',
                    pipeline: [
                        {
                            $project: {
                                name: 1,
                                profilePicture: 1
                            }
                        }
                    ]
                }
            });
            pagenatedAggregationPipeline.push({
                $unwind: {
                    path: '$assignedTo',
                    preserveNullAndEmptyArrays: true
                }
            });
        }

        if (getTasksDto.sortBy == TaskSortBy.reportingTo) {
            pagenatedAggregationPipeline.push({
                $lookup: {
                    from: Collections.users,
                    localField: 'reportingTo',
                    foreignField: '_id',
                    as: 'reportingTo',
                    pipeline: [
                        {
                            $project: {
                                name: 1,
                                profilePicture: 1
                            }
                        }
                    ]
                }
            });
            pagenatedAggregationPipeline.push({
                $unwind: {
                    path: '$reportingTo',
                    preserveNullAndEmptyArrays: true
                }
            });
        }

        const matchedTasks = await this.taskModel.aggregate([
            ...pagenatedAggregationPipeline,
            { $sort: sort },
            { $skip: ((getTasksDto.page ?? 1) - 1) * (getTasksDto.limit ?? 10) },
            { $limit: getTasksDto.limit },
        ]).collation({ locale: "en" });

        const tasks = await this.taskModel.populate(matchedTasks, this.populateQuery);

        const countAggregationPipeline = [
            ...taskMatchPipeline,
            {
                $count: 'count'
            }
        ];

        const totalCount = await this.taskModel.aggregate(countAggregationPipeline).exec();

        return {
            items: tasks,
            total: totalCount[0]?.count ?? 0,
            page: getTasksDto.page,
            limit: getTasksDto.limit
        };

    }


    /** Find a single task.
     * 
     * @param id 
     * @param isActive 
     * @returns 
     */
    async findOne(id: Types.ObjectId, userId?: string, isActive?: boolean): Promise<Task | null> {
        let query: any = {};
        query._id = id;

        if (userId != null) {
            const canViewAllTasks = await this.employeePermissionService.getPermission(userId, Policies.workTaskViewAllTasks);

            if (!canViewAllTasks) {
                const canViewOwnTask = await this.employeePermissionService.getPermission(userId, Policies.workTaskViewOwnTasks);

                if (!canViewOwnTask) {
                    throw new UnauthorizedException('You are not authorized to view Tasks');
                }
                query.$or = [{ reportingTo: userId }, { assignedTo: userId }, { createdBy: userId }];
            }
        }

        if (isActive !== undefined) {
            query.isActive = isActive;
        }

        const task = await this.taskModel.findOne(query).populate(this.populateQuery).exec();

        // TODO: authorize.

        return task;
    }


    /** Update a single task
     * 
     * @param id 
     * @param updateTaskDto 
     * @param by 
     * @returns 
     */
    async update(id: Types.ObjectId, updateTaskDto: UpdateTaskDto, by: string): Promise<Task | null> {

        const task = await this.taskModel.findOne({ _id: id });

        if (!task) {
            throw new HttpException('Task not found', HttpStatus.NOT_FOUND);
        }

        const canEditAllTasks = await this.employeePermissionService.getPermission(by, Policies.workTaskEditAllTask);
        if (!canEditAllTasks) {
            const canEditOwnTask = await this.employeePermissionService.getPermission(by, Policies.workTaskEditOwnTask);
            if (!canEditOwnTask) {
                throw new UnauthorizedException('You are not authorized to view Tasks');
            }
            if (task.reportingTo != by && task.createdBy != by && !task.assignedTo.includes(by)) {
                throw new UnauthorizedException('You are not authorized to edit this tasks');
            }
        }
        return this.taskModel.findOneAndUpdate({ _id: id }, updateTaskDto, { new: true }).populate(this.populateQuery).exec();
    }


    /** Update task status.
     * 
     * @param id 
     * @param updateTaskStatusDto 
     * @param userId 
     * @returns 
     */
    async updateTaskStatus(id: Types.ObjectId, updateTaskStatusDto: UpdateTaskStatusDto, updatedBy: string): Promise<Task | null> {
        const task = await this.taskModel.findOne({ _id: new Types.ObjectId(id) }).exec();

        if (!task) {
            throw new HttpException('Task not found', HttpStatus.NOT_FOUND);
        }

        const canEditAllTasks = await this.employeePermissionService.getPermission(updatedBy, Policies.workTaskEditAllTask);
        if (!canEditAllTasks) {
            const canEditOwnTask = await this.employeePermissionService.getPermission(updatedBy, Policies.workTaskEditOwnTask);
            if (!canEditOwnTask) {
                throw new UnauthorizedException('You are not authorized to view Tasks');
            }
            if (task.reportingTo != updatedBy && task.createdBy != updatedBy && !task.assignedTo.includes(updatedBy)) {
                throw new UnauthorizedException('You are not authorized to edit this tasks');
            }
        }

        task.status = updateTaskStatusDto.status;

        if (task.status == TaskStatus.cancelled) {
            task.cancelledReason = updateTaskStatusDto.reason;
            task.isActive = false;
        }

        const note = new Note();
        note.note = `Status changed to ${updateTaskStatusDto.status}.`;
        note.by = updatedBy;
        task.notes.push(note);

        await task.save();
        const populatedTask = await task.populate(this.populateQuery);

        this.eventEmitter.emit(
            Events.taskStatusChanged,
            populatedTask,
        );

        return populatedTask;
    }

    /** Update doc folder of a task.
   * 
   * @param taskId 
   * @param docFolder 
   * @returns 
   */
    async updateDocFolder(taskId: Types.ObjectId, docFolder: Types.ObjectId): Promise<Task | null> {
        const task = await this.taskModel.findOneAndUpdate({ _id: new Types.ObjectId(taskId) }, {
            docFolder: docFolder
        }, { new: true })
            .populate(this.populateQuery);

        return task;
    }



    /** Add note to task.
     * 
     * @param id 
     * @param note 
     * @param userId 
     * @returns 
     */
    async addNote(id: Types.ObjectId, createTaskNoteDto: CreateTaskNoteDto, addedBy: string): Promise<Task> {

        const task = await this.taskModel.findOne({ _id: new Types.ObjectId(id) });

        if (!task) {
            throw new HttpException('Task not found', HttpStatus.NOT_FOUND);
        }

        task.notes.push({
            note: createTaskNoteDto.note,
            by: addedBy,
            isAuto: false
        })

        await task.save();

        return task.populate(this.populateQuery);
    }



    /** Update task activate status.
     * 
     * @param id 
     * @param isActive 
     * @returns 
     */
    async updateActivate(id: Types.ObjectId, isActive: boolean = true, deactivateReason?: string): Promise<Task | null> {
        const task = await this.taskModel.findOne({ _id: new Types.ObjectId(id) }).exec();

        if (!task || task.isActive == isActive) {
            return null;
        }
        task.isActive = isActive;

        if (!isActive && deactivateReason) {
            task.deactivateReason = deactivateReason;
        }

        await task.save();
        return await task.populate(this.populateQuery);
    }


    /** Task cancelled event handler.
     * 
     * @param taskId 
     */
    @OnEvent(Events.taskCancelled)
    async handleTaskCancelledEvent(taskId: Types.ObjectId) {

        await this.taskModel.updateMany({ _id: taskId }, { status: TaskStatus.cancelled, isActive: false });

    }


    /** Task status updated event handler.
     * 
     * @param task 
     */
    @OnEvent(Events.taskStatusChanged)
    async handleTaskStatusUpdatedEvent(task: Task) {
        switch (task.status) {
            case TaskStatus.cancelled:
                this.handleTaskStatusCancelledEvent(task);
                break;

            case TaskStatus.completed:
                this.handleTaskStatusDoneEvent(task);
                break;

            default:
                break;
        }
    }

    async handleTaskStatusCancelledEvent(task: Task) {
        await this.eventEmitter.emit(Events.taskCancelled, task);
    }

    async handleTaskStatusDoneEvent(task: Task) {
        try {
            // TO-DO
        } catch (error) {
            Logger.error(error)
        }
    }



    /** Employee CRO migration event handler.
     *
     * @param MigrateCROEvent
     */
    @OnEvent(Events.employeeDeactivated)
    async handleEmployeeDeactivatedEvent(payload: EmployeeDeactivatedEventDto) {
        try {

            if (payload.employee == null || payload.migrateTo == null) {
                Logger.error("Employee or migrateTo is null.");
                return;
            }

            await this.taskModel.updateMany(
                { reportingTo: payload.employee._id, isActive: true },
                {
                    $set: {
                        "reportingTo.$": payload.migrateTo,
                    }
                }
            );

            await this.taskModel.updateMany(
                { assignedTo: payload.employee._id, isActive: true },
                {
                    $set: {
                        "assignedTo.$": payload.migrateTo,
                    }
                }
            );

        } catch (error) {
            Logger.error(error);
        }
    }



    @Cron(CronExpression.EVERY_DAY_AT_5AM, { timeZone: 'Asia/Kolkata' })
    async handleUpcomingRecurringTask() {

        const currentTime = DateTime.now();

        const endOfToday = currentTime.endOf('day');

        const tasks = await this.taskModel.find({
            isActive: true,
            isRecurred: false,
            repeatType: TaskRepeatType.recurring,
            nextOccurrence: { $lte: endOfToday }
        }).populate(this.detailedPopulateQuery).exec();

        for (const task of tasks) {
            await this.createTaskFromTask(task);
            task.isRecurred = true;
            await task.save();
            delay(100)
        }

        Logger.log(`Total tasks: ${tasks.length} \n Cron: ${currentTime.toFormat('yyyy-MM-dd HH:mm:ss')} \n Tasks: ${tasks}`);
    }



    async createTaskFromTask(task: Task) {
        try {

            const createTaskDto: CreateTaskDto = new CreateTaskDto();
            createTaskDto.assignedTo = task.assignedTo;
            createTaskDto.branch = task.branch?._id.toString();
            createTaskDto.createdFrom = task._id.toString();
            createTaskDto.dueRecurrence = task.dueRecurrence;
            createTaskDto.endAt = task.endAt;
            createTaskDto.name = task.name;
            createTaskDto.recurrence = task.recurrence;
            createTaskDto.repeatType = task.repeatType;
            createTaskDto.reportingTo = task.reportingTo;
            createTaskDto.startAt = new Date();
            createTaskDto.status = TaskStatus.pending;

            await this.create(createTaskDto, task.createdBy);

        } catch (error) {
            Logger.error(error)
        }
    }



}