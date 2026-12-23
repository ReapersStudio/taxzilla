import { Injectable } from '@nestjs/common';
import { UpdateConfigDto } from '../dto/update-config.dto';
import { InjectModel } from '@nestjs/mongoose';
import { Config } from '../entities/config.schema';
import { Model, Types } from 'mongoose';
import { Collections } from '@app/shared';
import { JobStatusConfig } from 'src/jobs/entities/schema/job-status.schema';
import { CreateTaskStatusDto } from '../dto/create-task-status.dto';
import { UpdateTaskStatusDto } from '../dto/update-task-status.dto';
import { DesignationRoleConfig } from '../entities/role-config.schema';

@Injectable()
export class ConfigsService {

  constructor(
    @InjectModel(Collections.configs) private readonly configsModel: Model<Config>,
  ) { }


  /** Fetch all configs.
   * 
   * @returns 
   */
  async fetch(select: string[] = []): Promise<Config | null> {
    return await this.configsModel.findOne().select(select).exec();
  }


  /** Get designation of a specific role keys matched on designation config.
   * 
   * @param updateConfigDto 
   * @returns 
   */
  async getRoleConfigs(roleKeys: string[]): Promise<Types.ObjectId[] | null> {
    const config = await this.configsModel.findOne().select('roles').exec();
    if (!config?.roles) {
      return null;
    }
    const designations = [];
    for (const key of roleKeys) {
      if (key == 'admin') {
        designations.push(config.roles.admin);
      } else if (key == 'cro') {
        designations.push(config.roles.cro);
      } else if (key == 'pro') {
        designations.push(config.roles.pro);
      } else if (key == 'accounts') {
        designations.push(config.roles.accounts);
      }
    }
    return designations;
  }

  /** Update the configuration settings.
   * 
   * @param updateConfigDto 
   * @returns 
   */
  async update(updateConfigDto: UpdateConfigDto): Promise<Config | null> {
    return this.configsModel.findOneAndUpdate({}, updateConfigDto, { 'new': true });
  }

  /** Update the role configuration.
   * 
   * @param roleConfig 
   * @returns 
   */
  async updateRoleConfig(roleConfig: DesignationRoleConfig): Promise<Config | null> {
    return this.configsModel.findOneAndUpdate({}, { roles: roleConfig }, { 'new': true });
  }



  /** Create Task Status
   * 
   * @param createTaskStatusDto 
   * @returns 
   */
  async createTaskStatus(createTaskStatusDto: CreateTaskStatusDto) {

    const taskStatus: JobStatusConfig = new JobStatusConfig();
    taskStatus.name = createTaskStatusDto.name;
    taskStatus.color = createTaskStatusDto.color;

    return this.configsModel.findOneAndUpdate({}, {
      $push: {
        tasksStatus: taskStatus
      }
    }, { 'new': true });
  }


  /** Update Task Status
   * 
   * @param id 
   * @param updateTaskStatusDto 
   * @returns 
   */
  async updateTaskStatus(id: Types.ObjectId, updateTaskStatusDto: UpdateTaskStatusDto) {

    return this.configsModel.findOneAndUpdate(
      {},
      { $set: { "tasksStatus.$[element].color": updateTaskStatusDto.color } },
      { arrayFilters: [{ "element._id": id }], 'new': true }
    );

  }


  /** Update Activation of Task Status.
   * 
   * @param id 
   * @param isActive 
   * @returns 
   */
  async updateActivateTaskStatus(id: Types.ObjectId, isActive: boolean) {

    return this.configsModel.findOneAndUpdate(
      {},
      { $set: { "tasksStatus.$[element].isActive": isActive } },
      { arrayFilters: [{ "element._id": id }], 'new': true }
    );

  }

}
