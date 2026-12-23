import { Prop, Schema } from "@nestjs/mongoose";

@Schema({ _id: false })
export class ClientPermission {
    @Prop({ required: true, default: false })
    access: boolean;

    @Prop({ required: true, default: false })
    createClient: boolean;

    @Prop({ required: true, default: false })
    viewClients: boolean;

    @Prop({ required: true, default: false })
    editClient: boolean;

    @Prop({ required: true, default: false })
    deactivateClient: boolean;

    @Prop({ required: true, default: false })
    activateClient: boolean;
}


@Schema({ _id: false })
export class AccountPermission {
    @Prop({ required: true, default: false })
    access: boolean;

    @Prop({ required: true, default: false })
    createAccount: boolean;

    @Prop({ required: true, default: false })
    viewAccounts: boolean;

    @Prop({ required: true, default: false })
    editAccount: boolean;

    @Prop({ required: true, default: false })
    deactivateAccount: boolean;

    @Prop({ required: true, default: false })
    activateAccount: boolean;
}



@Schema({ _id: false })
export class DocumentPermission {
    @Prop({ required: true, default: false })
    access: boolean;

    @Prop({ required: true, default: false })
    createDocument: boolean;

    @Prop({ required: true, default: false })
    viewDocuments: boolean;

    @Prop({ required: true, default: false })
    editDocument: boolean;

    @Prop({ required: true, default: false })
    deactivateDocument: boolean;

    @Prop({ required: true, default: false })
    activateDocument: boolean;
}


@Schema({ _id: false })
export default class ClientsPermission {

    @Prop({ required: true, type: AccountPermission, default: new AccountPermission() })
    account: AccountPermission;

    @Prop({ required: true, type: ClientPermission, default: new ClientPermission() })
    client: ClientPermission;

    @Prop({ required: true, type: DocumentPermission, default: new DocumentPermission() })
    document: DocumentPermission;

}