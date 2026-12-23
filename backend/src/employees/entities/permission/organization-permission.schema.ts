import { Prop, Schema } from "@nestjs/mongoose";


@Schema({ _id: false })
export class BranchPermission {
    @Prop({ required: true, default: false })
    access: boolean;

    @Prop({ required: true, default: false })
    createBranch: boolean;

    @Prop({ required: true, default: false })
    viewBranches: boolean;

    @Prop({ required: true, default: false })
    editBranch: boolean;

    @Prop({ required: true, default: false })
    deactivateBranch: boolean;

    @Prop({ required: true, default: false })
    activateBranch: boolean;
}


@Schema({ _id: false })
export class DepartmentPermission {
    @Prop({ required: true, default: false })
    access: boolean;

    @Prop({ required: true, default: false })
    createDepartment: boolean;

    @Prop({ required: true, default: false })
    viewDepartments: boolean;

    @Prop({ required: true, default: false })
    editDepartment: boolean;

    @Prop({ required: true, default: false })
    deactivateDepartment: boolean;

    @Prop({ required: true, default: false })
    activateDepartment: boolean;
}


@Schema({ _id: false })
export class DesignationPermission {
    @Prop({ required: true, default: false })
    access: boolean;

    @Prop({ required: true, default: false })
    createDesignation: boolean;

    @Prop({ required: true, default: false })
    viewDesignations: boolean;

    @Prop({ required: true, default: false })
    editDesignations: boolean;

    @Prop({ required: true, default: false })
    deactivateDesignation: boolean;

    @Prop({ required: true, default: false })
    activateDesignation: boolean;
}


@Schema({ _id: false })
export class EmployeePermission {
    @Prop({ required: true, default: false })
    access: boolean;

    @Prop({ required: true, default: false })
    createEmployee: boolean;

    @Prop({ required: true, default: false })
    viewEmployees: boolean;

    @Prop({ required: true, default: false })
    editEmployee: boolean;

    @Prop({ required: true, default: false })
    deactivateEmployee: boolean;

    @Prop({ required: true, default: false })
    activateEmployee: boolean;

    @Prop({ required: true, default: false })
    viewEmployeePermissions: boolean;

    @Prop({ required: true, default: false })
    editEmployeePermissions: boolean;
}


@Schema({ _id: false })
export class ConfigPermission {
    @Prop({ required: true, default: false })
    access: boolean;

    @Prop({ required: true, default: false })
    editQuoteOfTheDay: boolean;

    @Prop({ required: true, default: false })
    editPrefixes: boolean;

    @Prop({ required: true, default: false })
    editRoles: boolean;

    @Prop({ required: true, default: false })
    manageTaskStatus: boolean;
}

@Schema({ _id: false })
export class MigrationPermission {
    @Prop({ required: true, default: false })
    access: boolean;
}


@Schema({ _id: false })
export default class OrganizationPermission {

    @Prop({ required: true, type: BranchPermission, default: new BranchPermission() })
    branch: BranchPermission;

    @Prop({ required: true, type: DepartmentPermission, default: new DepartmentPermission() })
    department: DepartmentPermission;

    @Prop({ required: true, type: DesignationPermission, default: new DesignationPermission() })
    designation: DesignationPermission;

    @Prop({ required: true, type: EmployeePermission, default: new EmployeePermission() })
    employee: EmployeePermission;

    @Prop({ required: true, type: ConfigPermission, default: new ConfigPermission() })
    config: ConfigPermission;

    @Prop({ required: true, type: MigrationPermission, default: new MigrationPermission() })
    migration: MigrationPermission;

}
