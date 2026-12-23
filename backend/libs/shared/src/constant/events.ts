export class Events {
    static readonly accountCreated: string = "account.created";

    static readonly agentDeactivated: string = "agent.deactivated";
    static readonly agentClientsTransferRequest: string = "agent.clients.transfer.request";

    static readonly clientCreated: string = "client.created";

    static readonly documentApproved: string = "document.approved";
    static readonly documentRejected: string = "document.rejected";
    static readonly documentUploaded: string = "document.uploaded";

    static readonly employeeCreated: string = "employee.created";
    static readonly employeeCROMigration: string = "employee.croMigration";
    static readonly employeeUpdatedBasicInfo: string = "employee.updated.basicInfo";
    static readonly employeeActivated: string = "employee.activated";
    static readonly employeeDeactivated: string = "employee.deactivated";

    static readonly enquiryConfirmed: string = "enquiry.confirmed";
    static readonly enquiryCreated: string = "enquiry.created";

    static readonly exception: string = "exception";

    static readonly notificationCreated: string = "notification.created";

    static readonly jobCancelled: string = "job.cancelled";
    static readonly jobCreated: string = "job.created";
    static readonly jobCreatedForEnquiry: string = "job.created.forEnquiry";
    static readonly jobUpdated: string = "job.updated";
    static readonly jobDocumentFolderCreated: string = "job.document.folder.created";
    static readonly jobDocumentApproved: string = "job.document.approved";
    static readonly jobDocumentRejected: string = "job.document.rejected";
    static readonly jobDocumentUploaded: string = "job.document.uploaded";
    static readonly jobNoteAdded: string = "job.note.added";
    static readonly jobStatusChanged: string = "job.status.changed";

    static readonly optionsDocTypeCreated: string = "options.docType.created";
    static readonly optionsDocTypeFolderCreated: string = "options.docType.folder.created";
    static readonly optionsDocTypeFileUploaded: string = "options.docType.file.uploaded";

    static readonly optionsPasswordSiteCreated: string = "options.passwordSite.created";
    static readonly optionsPasswordSiteUpdated: string = "options.passwordSite.updated";

    static readonly passwordCreated: string = "password.created";
    static readonly passwordChanged: string = "password.changed";
    static readonly passwordEdited: string = "password.edited";
    static readonly passwordViewed: string = "password.viewed";
    static readonly passwordActivated: string = "password.activated";
    static readonly passwordDeactivated: string = "password.deactivated";
    static readonly passwordExpired: string = "password.expired";

    static readonly requiredDocsSpecimenUploaded: string = 'requiredDocs.specimen.uploaded';

    static readonly serviceCreated: string = "service.created";
    static readonly serviceRejected: string = "service.rejected";
    static readonly serviceApproved: string = "service.approved";

    static readonly taskCancelled: string = "task.cancelled";
    static readonly taskCreated: string = "task.created";
    static readonly taskDocumentFolderCreated: string = "task.document.folder.created";
    static readonly taskDocumentApproved: string = "task.document.approved";
    static readonly taskDocumentRejected: string = "task.document.rejected";
    static readonly taskDocumentUploaded: string = "task.document.uploaded";
    static readonly taskNoteAdded: string = "task.note.added";
    static readonly taskStatusChanged: string = "task.status.changed";
    static readonly taskUpdated: string = "task.updated";

    static readonly userVerified: string = "user.verified";

    static readonly profilePictureUpdated: string = "user.profilePicture.updated";
}