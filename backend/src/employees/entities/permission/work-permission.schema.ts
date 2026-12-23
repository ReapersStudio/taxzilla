import { Prop, Schema } from "@nestjs/mongoose";


@Schema({ _id: false })
export class JobPermission {
    @Prop({ required: true, default: false })
    access: boolean;

    @Prop({ required: true, default: false })
    createJob: boolean;

    @Prop({ required: true, default: false })
    viewAllJobs: boolean;

    @Prop({ required: true, default: false })
    viewOwnJobs: boolean;

    @Prop({ required: true, default: false })
    editAllJobs: boolean;

    @Prop({ required: true, default: false })
    editOwnJobs: boolean;

    @Prop({ required: true, default: false })
    assignEmployee: boolean;

    @Prop({ required: true, default: false })
    activateJob: boolean;

    @Prop({ required: true, default: false })
    deactivateJob: boolean;
}


@Schema({ _id: false })
export class TaskPermission {
    @Prop({ required: true, default: false })
    access: boolean;

    @Prop({ required: true, default: false })
    createTask: boolean;

    @Prop({ required: true, default: false })
    viewAllTasks: boolean;

    @Prop({ required: true, default: false })
    viewOwnTasks: boolean;

    @Prop({ required: true, default: false })
    editAllTasks: boolean;

    @Prop({ required: true, default: false })
    editOwnTasks: boolean;

    @Prop({ required: true, default: false })
    activateTask: boolean;

    @Prop({ required: true, default: false })
    deactivateTask: boolean;
}



@Schema({ _id: false })
export default class WorkPermission {

    @Prop({ required: true, type: TaskPermission, default: new TaskPermission() })
    task: TaskPermission;

    @Prop({ required: true, type: JobPermission, default: new JobPermission() })
    job: JobPermission;

}