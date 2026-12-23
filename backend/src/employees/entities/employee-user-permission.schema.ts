import { Collections } from '@app/shared';
import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { HydratedDocument } from 'mongoose';
import OrganizationPermission from './permission/organization-permission.schema';
import ServicesPermission from './permission/services-permission.schema';
import ClientsPermission from './permission/client-permission.schema';
import ExternalPermission from './permission/external-permission.schema';
import OptionsPermission from './permission/options-permission.schema';
import SalesPermission from './permission/sales-permission.schema';
import WorkPermission from './permission/work-permission.schema';
import { isUUID } from 'class-validator';
import { randomUUID } from "crypto";

export type EmployeeUserPermissionDocument = HydratedDocument<EmployeeUserPermission>;

@Schema({ collection: Collections.employeesPermision, timestamps: true, versionKey: false })
export class EmployeeUserPermission {

    @Prop({ type: String, validate: { validator: (v: any) => isUUID(v), message: 'Invalid user ID.' }, auto: true, default: () => randomUUID() })
    _id: string;

    @Prop({ required: true, type: ClientsPermission, default: new ClientsPermission() })
    clients: ClientsPermission;

    @Prop({ required: true, type: ExternalPermission, default: new ExternalPermission() })
    external: ExternalPermission;

    @Prop({ required: true, type: OptionsPermission, default: new OptionsPermission() })
    options: OptionsPermission;

    @Prop({ required: true, type: OrganizationPermission, default: new OrganizationPermission() })
    organization: OrganizationPermission;

    @Prop({ required: true, type: SalesPermission, default: new SalesPermission() })
    sales: SalesPermission;

    @Prop({ required: true, type: ServicesPermission, default: new ServicesPermission() })
    services: ServicesPermission;

    @Prop({ required: true, type: WorkPermission, default: new WorkPermission() })
    work: WorkPermission;

}


export const EmployeeUserPermissionSchema = SchemaFactory.createForClass(EmployeeUserPermission);