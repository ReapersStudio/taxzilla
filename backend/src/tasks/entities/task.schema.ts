import { Collections, TaskRepeatType, Priority, Recurrence, RepeatType } from '@app/shared';
import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { IsEnum, isUUID } from 'class-validator';
import { HydratedDocument, SchemaTypes, Types } from 'mongoose';
import { Note } from 'libs/shared/src/model/schema/note.schema';
import { TaskStatus } from '../enum/task-status.enum';

export type TaskDocument = HydratedDocument<Task>;

/** Task
 * 
 * @typedef {Object} Task
 * @property {string} _id - ID of the task
 * @property {string} name - Name of the task
 * @property {boolean} isActive - Active status of the task
 */
@Schema({ collection: Collections.tasks, timestamps: true, versionKey: false })
export class Task {

  @Prop({ type: SchemaTypes.ObjectId, auto: true })
  _id: Types.ObjectId;

  @Prop({ required: true })
  name: string;

  @Prop({ type: [String], validate: { validator: (v: string[]) => v.every(uuid => isUUID(uuid)), message: 'Invalid user ID.' }, ref: Collections.users })
  assignedTo: string[];

  @Prop({ type: SchemaTypes.ObjectId, ref: Collections.branches })
  branch: Types.ObjectId;

  @Prop()
  cancelledReason: string;

  @Prop({ required: true, type: String, validate: { validator: (v: any) => isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
  createdBy: string;

  @Prop({ type: SchemaTypes.ObjectId, ref: Collections.tasks })
  createdFrom: Types.ObjectId;

  @Prop()
  deactivateReason: string;

  @Prop({ type: SchemaTypes.ObjectId, ref: Collections.documents })
  docFolder: Types.ObjectId;

  @Prop({ default: Date.now })
  dueAt: Date;

  @Prop()
  dueRecurrence: Recurrence;

  @Prop({ default: Date.now })
  endAt: Date;

  @Prop({ default: false })
  isRecurred: boolean;

  @Prop({})
  nextOccurrence: Date;

  @Prop({ type: [Note] })
  notes: Note[];

  @Prop({ type: SchemaTypes.ObjectId, ref: Collections.tasks })
  parent: Task;

  @Prop({ default: Priority.medium, enum: Priority })
  priority: string;

  @Prop({ type: Recurrence })
  recurrence: Recurrence;

  @Prop({ default: TaskRepeatType.once, enum: TaskRepeatType })
  @IsEnum(TaskRepeatType)
  repeatType: string;

  @Prop({ validate: { validator: (v: any) => v === null || isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
  reportingTo: string;

  @Prop({ default: Date.now })
  startAt: Date;

  @Prop({ default: TaskStatus.pending })
  status: string;

  @Prop({
    unique: true
  })
  taskId: string;

  @Prop({ default: true })
  isActive: boolean;

}

export const TaskSchema = SchemaFactory.createForClass(Task);