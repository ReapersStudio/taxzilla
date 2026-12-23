import { forwardRef, HttpException, HttpStatus, Inject, Injectable, Logger, NotFoundException } from "@nestjs/common";
import { InjectModel } from "@nestjs/mongoose";
import { Model, Types } from "mongoose";
import { Collections, Policies } from "@app/shared";
import ClientsPermission, { AccountPermission, ClientPermission, DocumentPermission } from "../entities/permission/client-permission.schema";
import ExternalPermission, { AgentPermission, VendorPermission } from "../entities/permission/external-permission.schema";
import OptionsPermission, { CountryPermission, DistrictPermission, StatePermission, IndustryPermission, SubIndustryPermission, ReasonPermission, VendorTypePermission, DocTypePermission, PasswordSitePermission } from "../entities/permission/options-permission.schema";
import OrganizationPermission, { BranchPermission, ConfigPermission, DepartmentPermission, DesignationPermission, EmployeePermission, MigrationPermission } from "../entities/permission/organization-permission.schema";
import SalesPermission, { EnquiryPermission } from "../entities/permission/sales-permission.schema";
import ServicesPermission, { ServicePermission, VerticalPermission } from "../entities/permission/services-permission.schema";
import UpdateEmployeePermissionDto from "../dto/permission/update-employee-permission.dto";
import WorkPermission, { TaskPermission, JobPermission } from "../entities/permission/work-permission.schema";
import { DesignationsService } from "src/designations/service/designations.service";
import { EmployeesService } from "./employees.service";
import { GetEmployeesDto } from "../dto/get-employees.dto";
import { EmployeeUserPermission } from "../entities/employee-user-permission.schema";


@Injectable()
export class EmployeePermissionService {

    constructor(
        @InjectModel(Collections.employeesPermision) private readonly employeePermissionModel: Model<EmployeeUserPermission>,
        @Inject(forwardRef(() => DesignationsService)) private readonly designationsService: DesignationsService,
        @Inject(forwardRef(() => EmployeesService)) private readonly employeesService: EmployeesService,
    ) { }

    async create(id: string): Promise<EmployeeUserPermission> {

        let existingEmployeePermission = await this.employeePermissionModel.findById(id);

        if (existingEmployeePermission) {
            throw new HttpException('Employee permission already exists', HttpStatus.BAD_REQUEST);
        }

        const employeePermissionModel = new this.employeePermissionModel(defaultUserPermissions());
        employeePermissionModel._id = id;

        return await employeePermissionModel.save();
    }


    async applyDesignationPermissionForAll(designationId: Types.ObjectId): Promise<void> {

        const getEmployeesDto: GetEmployeesDto = new GetEmployeesDto();
        getEmployeesDto.designation = [designationId.toString()];
        getEmployeesDto.page = 1
        getEmployeesDto.limit = 1;

        // TODO: Optimize this code with applyDesignationPermissions function.
        let employeesResponse = await this.employeesService.findAll(getEmployeesDto);
        if (employeesResponse.total > 1) {
            getEmployeesDto.page = 1;
            getEmployeesDto.limit = employeesResponse.total;
            employeesResponse = await this.employeesService.findAll(getEmployeesDto);
        }

        for (const employee of employeesResponse.items) {
            try {
                await this.applyDesignationPermissions(employee._id);
            } catch (error) {
                Logger.error(`Error applying designation permissions for employee ${employee._id}: ${error.message}`);
            }
        }
    }


    /**
     *
     * @param employeeId
     * @returns
     */
    async applyDesignationPermissions(employeeId: string): Promise<EmployeeUserPermission | null> {

        const employee = await this.employeesService.findOne(employeeId);

        if (!employee) {
            throw new NotFoundException('Employee not found.');
        }

        if (employee.designation == null) {
            throw new NotFoundException('Employee designation not set.');
        }

        const designation = await this.designationsService.findOne(employee.designation, true);

        if (!designation) {
            throw new NotFoundException('Designation not found.');
        }

        designation.permissions._id = employeeId;

        let employeePermission = await this.employeePermissionModel.findById(employeeId);

        if (!employeePermission) {
            throw new HttpException('Employee permission not found.', HttpStatus.NOT_FOUND);
        }

        employeePermission.set(designation.permissions);

        return await employeePermission.save();
    }


    /**
     * 
     * @param id 
     * @param updateEmployeePermissionDto 
     * @returns 
     */
    async updatePermission(id: string, updateEmployeePermissionDto: UpdateEmployeePermissionDto): Promise<EmployeeUserPermission | null> {

        const employeePermission = await this.employeePermissionModel.findOne({ _id: id }).select(updateEmployeePermissionDto.permission);

        if (!employeePermission) {
            throw new HttpException('Employee permission not found', HttpStatus.NOT_FOUND);
        }

        let updateQuery: any = {};

        updateQuery[updateEmployeePermissionDto.permission] = updateEmployeePermissionDto.isEnabled;

        const updtedPermission = await this.employeePermissionModel.findOneAndUpdate({ _id: id }, {
            $set: updateQuery
        }, { new: true });

        return updtedPermission;
    }


    /**
     * 
     * @param id 
     * @returns 
     */
    async getPermissions(id: string, requestedBy: string): Promise<EmployeeUserPermission | null> {


        if (id.toString() != requestedBy) {
            const havePermission = await this.getPermission(requestedBy, Policies.organizationEmployeeViewEmployeePermissions);
            if (!havePermission) {
                throw new HttpException('You are not authorized to view employee permissions.', HttpStatus.UNAUTHORIZED);
            }
        }

        return await this.employeePermissionModel.findById(id);
    }


    /**
     * 
     * @param id 
     * @param permission 
     * @returns 
     */
    async getPermission(id: string, permission: string): Promise<boolean | null> {
        const employeePermission = await this.employeePermissionModel.findOne({ _id: id }).select(permission);

        if (!employeePermission) return null;

        const hasPermission = this.getNestedValue(employeePermission, permission);

        return hasPermission;
    }


    /**
     * 
     * @param permission 
     * @returns 
     */
    async getUsersByPermission(permission: string): Promise<EmployeeUserPermission[]> {
        const employees = await this.employeePermissionModel.find({ [permission]: true }).select('_id');
        return employees;
    }


    /**
     * 
     * @param obj 
     * @param permissionKey 
     * @returns 
     */
    getNestedValue(obj: EmployeeUserPermission, permissionKey: string) {
        const path = permissionKey.split('.');
        let value: any = obj;

        for (const key of path) {
            value = value[key];
            if (value === undefined) {
                return null;
            }
        }

        return value;
    }

}

export function defaultUserPermissions(): EmployeeUserPermission {
    const employeeUserPermission = new EmployeeUserPermission();


    employeeUserPermission.clients = new ClientsPermission();
    employeeUserPermission.clients.account = new AccountPermission();
    employeeUserPermission.clients.client = new ClientPermission();
    employeeUserPermission.clients.document = new DocumentPermission();


    employeeUserPermission.external = new ExternalPermission();
    employeeUserPermission.external.agent = new AgentPermission();
    employeeUserPermission.external.vendor = new VendorPermission();

    employeeUserPermission.options = new OptionsPermission();
    employeeUserPermission.options.country = new CountryPermission();
    employeeUserPermission.options.district = new DistrictPermission();
    employeeUserPermission.options.docType = new DocTypePermission();
    employeeUserPermission.options.industry = new IndustryPermission();
    employeeUserPermission.options.passwordSite = new PasswordSitePermission();
    employeeUserPermission.options.reason = new ReasonPermission();
    employeeUserPermission.options.state = new StatePermission();
    employeeUserPermission.options.subIndustry = new SubIndustryPermission();
    employeeUserPermission.options.vendorType = new VendorTypePermission();


    employeeUserPermission.organization = new OrganizationPermission();
    employeeUserPermission.organization.branch = new BranchPermission();
    employeeUserPermission.organization.config = new ConfigPermission();
    employeeUserPermission.organization.department = new DepartmentPermission();
    employeeUserPermission.organization.designation = new DesignationPermission();
    employeeUserPermission.organization.employee = new EmployeePermission();
    employeeUserPermission.organization.migration = new MigrationPermission();

    employeeUserPermission.sales = new SalesPermission();
    employeeUserPermission.sales.enquiry = new EnquiryPermission();

    employeeUserPermission.services = new ServicesPermission();
    employeeUserPermission.services.service = new ServicePermission();
    employeeUserPermission.services.vertical = new VerticalPermission();

    employeeUserPermission.work = new WorkPermission();
    employeeUserPermission.work.task = new TaskPermission();
    employeeUserPermission.work.job = new JobPermission();

    return employeeUserPermission;

}