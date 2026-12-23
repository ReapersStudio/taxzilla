import { BadRequestException, HttpException, HttpStatus, Inject, Injectable, Logger, NotFoundException, Post } from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { Model, Types } from 'mongoose';
import { Collections, EventData, Events, MigrateCROEvent, PaginationResponse, Policies, RepeatType } from '@app/shared';
import { Service } from 'src/services/entities/service.schema';
import { CreateServiceDto } from '../dto/create-service.dto';
import { UpdateServiceDto } from '../dto/update-service.dto';
import { GetServicesDto } from '../dto/get-services.dto';
import { ServiceFilterOptions } from '../dto/service-filter-options';
import { UpdateServicePricingDto } from '../dto/update-service-pricing.dto';
import { EventEmitter2, OnEvent } from '@nestjs/event-emitter';
import { EmployeePermissionService } from 'src/employees/service/employee-permission.service';
import { ServiceRejectedEventDto } from '../dto/service-rejected-event.dto';
import { RejectServiceDto } from '../dto/reject-service.dto';
import { EmployeeDeactivatedEventDto } from 'src/employees/dto/employee-deactivated-event.dto';
import { UpdateCompliantServiceDto } from '../dto/compliant/update-compliant-service.dto';
import { NextRecurrenceDto } from '../dto/next-recurrence.dto';
import { RecurrenceHelper } from 'src/utils/service/recurrence-helper';
import { DateTime } from 'luxon';


@Injectable()
export class ServicesService {

  private readonly populateQuery = [
    { path: "vertical", select: "name" },
    { path: "pricing.updatedBy", select: "name profilePicture" },
    { path: "process.assignTo", select: "name profilePicture" },
    { path: "process.croBasedAssignTo.cro", select: "name profilePicture" },
    { path: "process.croBasedAssignTo.pro", select: "name profilePicture" }
  ];

  private readonly detailedQuery = [
    { path: "compliantServices.services", select: "name vertical", populate: [{ path: "vertical", select: "name" }] },
    { path: "compliantServices.updatedBy", select: "name profilePicture" },
    { path: "createdBy", select: "name profilePicture" },
    { path: "pricing.updatedBy", select: "name profilePicture" },
    { path: "process.assignTo", select: "name profilePicture" },
    { path: "process.croBasedAssignTo.cro", select: "name profilePicture" },
    { path: "process.croBasedAssignTo.pro", select: "name profilePicture" },
    { path: "sites", select: "title url" },
    { path: "vertical", select: "name" },
  ];

  constructor(
    @InjectModel(Collections.services) private readonly serviceModel: Model<Service>,
    @Inject(EmployeePermissionService) private readonly employeePermissionService: EmployeePermissionService,
    private readonly eventEmitter: EventEmitter2
  ) { }

  async create(createServicesDto: CreateServiceDto, createdBy: string): Promise<Service> {
    if (createServicesDto.compliantServices) {
      for await (const compliantService of createServicesDto.compliantServices.services) {
        const service = await this.serviceModel.findById(compliantService);
        if (!service) {
          throw new NotFoundException(`Compliance Service with id ${compliantService} not found`);
        }
      }
    }

    createServicesDto.createdBy = createdBy;
    const createdServices = new this.serviceModel(createServicesDto);

    const canApproveService = await this.employeePermissionService.getPermission(createdBy, Policies.servicesServiceApproveService);

    if (canApproveService) {
      createdServices.isApproved = true;
    }

    await createdServices.save();

    const populatedService = await createdServices.populate(this.detailedQuery);

    this.eventEmitter.emit(Events.serviceCreated, populatedService);

    return populatedService;
  }


  /**
   * 
   * @param getServicesDto 
   * @returns 
   */
  async findAll(getServicesDto: GetServicesDto): Promise<PaginationResponse<Service[]>> {
    let query: ServiceFilterOptions = {};
    if (getServicesDto.isActive != undefined) query.isActive = getServicesDto.isActive;
    if (getServicesDto.isApproved != undefined) query.isApproved = getServicesDto.isApproved;
    if (getServicesDto.vertical) query.vertical = getServicesDto.vertical;
    if (getServicesDto.name) {
      query.name = { $regex: getServicesDto.name, $options: "i" };
    }

    let sort: any = {};
    sort[getServicesDto.sortBy] = getServicesDto.sortOrder;

    const services = await this.serviceModel.find(query).select({ sites: 0, compliantServices: 0 }).collation({ locale: "en" })
      .sort(sort)
      .skip((getServicesDto.page - 1) * getServicesDto.limit)
      .limit(getServicesDto.limit)
      .populate(this.populateQuery).exec();

    const total = await this.serviceModel.countDocuments(query);

    return {
      items: services,
      total,
      page: getServicesDto.page,
      limit: getServicesDto.limit
    };
  }


  /**
   * 
   * @param id 
   * @param isActive 
   * @returns 
   */
  async findOne(id: Types.ObjectId, isActive?: boolean): Promise<Service | null> {
    let query: any = {};
    query._id = id;

    if (isActive !== undefined) {
      query.isActive = isActive;
    }
    return this.serviceModel.findOne(query).select({ __v: 0 }).populate(this.detailedQuery).exec();
  }


  /**
   * 
   * @param id 
   * @param updateServiceDto 
   * @returns 
   */
  async update(id: Types.ObjectId, updateServiceDto: UpdateServiceDto): Promise<Service | null> {
    const updatedService = await this.serviceModel.findOneAndUpdate({ _id: id }, updateServiceDto, { new: true }).exec();

    if (!updatedService) {
      throw new NotFoundException('Service not found.');
    }

    if (updateServiceDto.recurAt) {
      updatedService.recurAt = updateServiceDto.recurAt;
    }

    if (updateServiceDto.process?.dueAt) { 
      updatedService.process.dueAt = updateServiceDto.process.dueAt;
    }

    await updatedService.save();

    return await updatedService.populate(this.detailedQuery);
  }


  /**
   * 
   * @param id 
   * @param updateServicePricingDto 
   * @returns 
   */
  async updatePricing(id: Types.ObjectId, updateServicePricingDto: UpdateServicePricingDto, by: string): Promise<Service> {

    if (!updateServicePricingDto.fees && !updateServicePricingDto.totalAmount) {
      throw new HttpException('No fees or total amount provided.', HttpStatus.BAD_REQUEST);
    }

    updateServicePricingDto.updatedBy = by;
    updateServicePricingDto.updatedOn = new Date();

    const service = await this.serviceModel.findByIdAndUpdate(id, {
      $set: {
        "pricing": updateServicePricingDto
      }
    }, { new: true }).exec();

    if (!service) throw new HttpException('Service not found.', HttpStatus.NOT_FOUND);

    return service.populate(this.detailedQuery);
  }



  async addCompliantService(id: Types.ObjectId, updateCompliantServiceDto: UpdateCompliantServiceDto, by: string): Promise<Service> {

    const compliantService = await this.serviceModel.findById(updateCompliantServiceDto.service);

    if (!compliantService) throw new NotFoundException('Compliant service not found.');

    const service = await this.serviceModel.findOneAndUpdate({ _id: id }, {
      $addToSet: {
        "compliantServices.services": updateCompliantServiceDto.service
      },
      $set: {
        "compliantServices.updatedBy": by,
        "compliantServices.updatedOn": new Date()
      }
    }, { new: true }).populate(this.detailedQuery).exec();

    if (!service) throw new NotFoundException('Service not found.');

    return service;
  }

  async removeCompliantService(id: Types.ObjectId, updateCompliantServiceDto: UpdateCompliantServiceDto, by: string): Promise<Service> {

    const compliantService = await this.serviceModel.findById(updateCompliantServiceDto.service);

    if (!compliantService) throw new NotFoundException('Compliant service not found.');

    const service = await this.serviceModel.findOneAndUpdate({ _id: id }, {
      $pull: {
        "compliantServices.services": updateCompliantServiceDto.service
      },
      $set: {
        "compliantServices.updatedBy": by,
        "compliantServices.updatedOn": new Date()
      }
    }, { new: true }).populate(this.detailedQuery).exec();

    if (!service) throw new NotFoundException('Service not found.');

    return service;
  }


  /**
   * 
   * @param id 
   * @returns 
   */
  async approveService(id: Types.ObjectId): Promise<Service> {
    const service = await this.serviceModel.findById(id);

    if (!service) throw new HttpException('Service not found.', HttpStatus.NOT_FOUND);

    if (service.isApproved) {
      throw new HttpException('Service was already approved.', HttpStatus.BAD_REQUEST);
    }

    service.isApproved = true;

    await service.save();

    const populatedService = await service.populate(this.populateQuery);

    this.eventEmitter.emit(Events.serviceApproved, populatedService);

    return populatedService;
  }


  /**
   *
   * @param id
   * @returns
   */
  async rejectService(id: Types.ObjectId, rejectServiceDto: RejectServiceDto): Promise<Service> {
    const service = await this.serviceModel.findById(id);

    if (!service) throw new HttpException('Service not found.', HttpStatus.NOT_FOUND);

    if (service.isApproved) {
      throw new HttpException('Service was not in approval stage.', HttpStatus.BAD_REQUEST);
    }

    if (id.toString() == rejectServiceDto.replaceWith) {
      throw new BadRequestException('Select proper service to replace with.');
    }

    const replaceWithService = await this.serviceModel.findById(rejectServiceDto.replaceWith);

    if (!replaceWithService || !replaceWithService.isActive || !replaceWithService.isApproved) {
      throw new BadRequestException('Replace with active and approved service.');
    }

    service.isApproved = false;
    service.isActive = false;

    await service.save();

    const populatedService = await service.populate(this.populateQuery);

    const serviceRejectedEventDto: ServiceRejectedEventDto = new ServiceRejectedEventDto();
    serviceRejectedEventDto.replaceWith = new Types.ObjectId(rejectServiceDto.replaceWith);
    serviceRejectedEventDto.service = populatedService;

    this.eventEmitter.emit(Events.serviceRejected, serviceRejectedEventDto);

    return populatedService;
  }


  /**
   * 
   * @param id 
   * @param isActive 
   * @returns 
   */
  async updateActivate(id: Types.ObjectId, isActive: boolean = true): Promise<Service | null> {
    const updatedService = await this.serviceModel.findOne({ _id: id }).exec();

    if (!updatedService || updatedService.isActive == isActive) {
      return null;
    }
    updatedService.isActive = isActive;
    await updatedService.save();
    return updatedService.populate(this.populateQuery);
  }


  async nextRecurrence(id: Types.ObjectId, nextRecurrenceDto: NextRecurrenceDto): Promise<{ nextRecurrence: Date | null, nextRecurrenceDueDate: Date | null }> {

    const service = await this.serviceModel.findById(id);

    if (!service) {
      throw new NotFoundException('Service not found.');
    }

    if (service.repeatType == RepeatType.once) {
      return { nextRecurrence: null, nextRecurrenceDueDate: null };
    }

    const startDate = nextRecurrenceDto.startDate ? DateTime.fromJSDate(nextRecurrenceDto.startDate) : DateTime.now();

    const nextRecurrence = RecurrenceHelper.getNextOccurrence(service.recurAt, startDate);
    const nextRecurrenceDueDate = RecurrenceHelper.generateDueDate(service.process.dueAt, nextRecurrence);

    return {
      nextRecurrence: nextRecurrence.toJSDate(),
      nextRecurrenceDueDate: nextRecurrenceDueDate.toJSDate()
    };
  }


  /** Employee CRO migration event handler.
   * 
   * @param migrateCROEvent 
   */
  @OnEvent(Events.employeeCROMigration)
  async handleEmployeeCROMigrationEvent(migrateCROEvent: MigrateCROEvent) {
    try {
      // Find services with the cro inside croBasedAssignedTo array of process array.
      const servicesToMigrate = await this.serviceModel.find({ "process.croBasedAssignTo.cro": migrateCROEvent.data.oldCRO });

      // TODO: Update status in event.
      migrateCROEvent.data.serviceProcess = servicesToMigrate.map(service => {
        const eventData = new EventData();
        eventData._id = service._id.toString();
        return eventData;
      });

      // TODO: Replace with update many positional update.
      for (const service of servicesToMigrate) {
        service.process.croBasedAssignTo?.forEach(cro => {
          if (cro.cro == migrateCROEvent.data.oldCRO) cro.cro = migrateCROEvent.data.newCRO;
        });
        service.steps.forEach(step => step.croBasedAssignTo?.forEach(cro => {
          if (cro.cro == migrateCROEvent.data.oldCRO) cro.cro = migrateCROEvent.data.newCRO;
        }));
        await service.save();
      }

    } catch (error) {
      Logger.error(error);
    }
  }

  @OnEvent(Events.employeeDeactivated)
  async handleEmployeeDeactivationEvent(employeeDeactivatedEventDto: EmployeeDeactivatedEventDto) {
    try {
      if (employeeDeactivatedEventDto.employee == null || employeeDeactivatedEventDto.migrateTo == null) {
        Logger.error("Employee or migrateTo is null.");
        return;
      }
      // Find services with the cro inside croBasedAssignedTo array of process array.
      const migratedServiceCROPRO = await this.serviceModel.updateMany({ "process.croBasedAssignTo.pro": employeeDeactivatedEventDto.employee._id, isActive: true },
        {
          $set: {
            "process.croBasedAssignTo.$[cro].pro": employeeDeactivatedEventDto.migrateTo
          }
        }
      );

      Logger.log(`Migrated Services CRO's PRO: ${migratedServiceCROPRO}`);

      const migratedServiceAssignedTo = await this.serviceModel.updateMany({ "process.assignTo": employeeDeactivatedEventDto.employee._id, isActive: true },
        {
          $set: {
            "process.assignTo": employeeDeactivatedEventDto.migrateTo
          }
        }
      );
      Logger.log(`Migrated Services Assigned To: ${migratedServiceAssignedTo}`);

    } catch (error) {
      Logger.error(error);
    }
  }

}