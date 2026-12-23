import { Controller, Get, Post, Body, Patch, Param, Delete, UseGuards, Req, HttpException, HttpStatus, Query, Put, Logger } from '@nestjs/common';
import { AuthzGuard, AuthnGuard, CustomRequest, ParseObjectIdPipe, Routes, Policy, Policies } from '@app/shared';
import { Types } from 'mongoose';
import { UpdateTaskDto } from '../../tasks/dto/update-task.dto';
import { UpdateTaskStatusDto } from '../../tasks/dto/update-task-status.dto';
import { TasksService } from '../service/tasks.service';
import { CreateTaskDto } from '../dto/create-task.dto';
import { Task } from '../entities/task.schema';
import { GetTasksDto } from '../dto/get-tasks.dto';
import { CreateTaskNoteDto } from '../dto/create-task-note.dto';


@Controller(Routes.tasks)
@UseGuards(AuthnGuard)
export class TasksController {

    constructor(private readonly tasksService: TasksService) { }


    @Post()
    async create(@Body() createTaskDto: CreateTaskDto, @Req() request: CustomRequest) {
        try {
            if (request.user == undefined) {
                throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED)
            }

            const createdTask = await this.tasksService.create(createTaskDto, request.user.username);
            return {
                message: 'task created successfully',
                data: createdTask
            }
        } catch (error) {
            Logger.error(error)

            if (error instanceof HttpException) throw error;
            throw new HttpException(error.message ?? 'Error creating task', HttpStatus.INTERNAL_SERVER_ERROR)
        }
    }


    @Get()
    async findAll(@Query() getTasksDto: GetTasksDto, @Req() request: CustomRequest) {
        try {
            const tasks = await this.tasksService.findAll(getTasksDto, request.user!.username);
            return {
                message: 'Tasks fetched successfully',
                data: tasks
            }
        } catch (error) {
            Logger.error(error)

            if (error instanceof HttpException) throw error;
            throw new HttpException(error.message ?? 'Error fetching tasks', HttpStatus.INTERNAL_SERVER_ERROR)
        }
    }


    @Get(':id')
    async findOne(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Query('isActive') isActive: boolean, @Req() request: CustomRequest) {
        try {
            const task = await this.tasksService.findOne(id, request.user?.username, isActive);

            return {
                message: 'Task fetched successfully',
                data: task
            }
        } catch (error) {
            Logger.error(error)

            if (error instanceof HttpException) throw error;
            throw new HttpException(error.message ?? 'Error fetching task', HttpStatus.INTERNAL_SERVER_ERROR)
        }

    }


    @Patch(':id')
    async update(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() updateTaskDto: UpdateTaskDto, @Req() request: CustomRequest) {
        if (request.user == undefined) {
            throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED)
        }

        try {
            const task = await this.tasksService.update(id, updateTaskDto, request.user.username);
            return {
                message: 'Task updated successfully',
                data: task
            }
        } catch (error) {
            Logger.error(error)

            if (error instanceof HttpException) throw error;
            throw new HttpException(error.message ?? 'Error updating task', HttpStatus.INTERNAL_SERVER_ERROR)
        }
    }

    @Put(':id/status')
    async updateStatus(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() updateTaskStatusDto: UpdateTaskStatusDto, @Req() request: CustomRequest) {
        if (request.user == undefined) {
            throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED)
        }

        try {
            const task = await this.tasksService.updateTaskStatus(id, updateTaskStatusDto, request.user.username);
            return {
                message: 'Task updated successfully.',
                data: task
            }
        } catch (error) {
            Logger.error(error)

            if (error instanceof HttpException) throw error;
            throw new HttpException(error.message ?? 'Error updating task', HttpStatus.INTERNAL_SERVER_ERROR)
        }
    }


    @Put(':id/activate')
    @Policy(Policies.workTaskActivateTask)
    @UseGuards(AuthzGuard)
    async activate(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
        try {
            const activatedTask = await this.tasksService.updateActivate(id, true);

            if (activatedTask == null) {
                throw new HttpException('Can\'t find task or already activated.', HttpStatus.INTERNAL_SERVER_ERROR)
            }

            return {
                message: 'Task activated successfully',
                data: activatedTask
            }
        } catch (error) {
            Logger.error(error)

            if (error instanceof HttpException) throw error;
            throw new HttpException(error.message ?? 'Error activating task.', HttpStatus.INTERNAL_SERVER_ERROR)
        }
    }


    @Delete(':id/deactivate')
    @Policy(Policies.workTaskDeactivateTask)
    @UseGuards(AuthzGuard)
    async deactivate(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
        try {
            const deactivatedTask = await this.tasksService.updateActivate(id, false);

            if (deactivatedTask == null) {
                throw new HttpException('Can\'t find task or already deactivated.', HttpStatus.INTERNAL_SERVER_ERROR)
            }

            return {
                message: 'Task deactivated successfully',
                data: deactivatedTask
            }
        } catch (error) {
            Logger.error(error)

            if (error instanceof HttpException) throw error;
            throw new HttpException(error.message ?? 'Error deactivating task.', HttpStatus.INTERNAL_SERVER_ERROR)
        }
    }

    @Post(':id/note')
    async addNote(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() createNoteDto: CreateTaskNoteDto, @Req() request: CustomRequest) {
        try {
            if (request.user == undefined) {
                throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED)
            }

            const task = await this.tasksService.addNote(id, createNoteDto, request.user.username);
            return {
                message: 'Note added successfully.',
                data: task
            }
        } catch (error) {
            Logger.error(error)

            if (error instanceof HttpException) throw error;
            throw new HttpException(error.message ?? 'Error updating task.', HttpStatus.INTERNAL_SERVER_ERROR)
        }
    }

}
