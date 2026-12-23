export class Policies {
    static readonly POLICY_VERSION = '2024-07-11';

    /// Organization
    // Branch
    static readonly organizationBranchAccess: string = "organization.branch.access";
    static readonly organizationBranchCreateBranch: string = "organization.branch.createBranch";
    static readonly organizationBranchViewBranches: string = "organization.branch.viewBranches";
    static readonly organizationBranchEditBranch: string = "organization.branch.editBranch";
    static readonly organizationBranchDeactivateBranch: string = "organization.branch.deactivateBranch";
    static readonly organizationBranchActivateBranch: string = "organization.branch.activateBranch";

    // Config
    static readonly organizationConfigAccess: string = "organization.config.access";
    static readonly organizationConfigEditQuoteOfTheDay: string = "organization.config.editQuoteOfTheDay";
    static readonly organizationConfigEditPrefixes: string = "organization.config.editPrefixes";
    static readonly organizationConfigEditRoles: string = "organization.config.editRoles";
    static readonly organizationConfigManageTaskStatus: string = "organization.config.manageTaskStatus";


    // Department
    static readonly organizationDepartmentAccess: string = "organization.department.access";
    static readonly organizationDepartmentCreateDepartment: string = "organization.department.createDepartment";
    static readonly organizationDepartmentViewDepartments: string = "organization.department.viewDepartments";
    static readonly organizationDepartmentEditDepartment: string = "organization.department.editDepartment";
    static readonly organizationDepartmentDeactivateDepartment: string = "organization.department.deactivateDepartment";
    static readonly organizationDepartmentActivateDepartment: string = "organization.department.activateDepartment";

    // Designation
    static readonly organizationDesignationAccess: string = "organization.designation.access";
    static readonly organizationDesignationCreateDesignation: string = "organization.designation.createDesignation";
    static readonly organizationDesignationViewDesignations: string = "organization.designation.viewDesignations";
    static readonly organizationDesignationEditDesignation: string = "organization.designation.editDesignations";
    static readonly organizationDesignationDeactivateDesignation: string = "organization.designation.deactivateDesignation";
    static readonly organizationDesignationActivateDesignation: string = "organization.designation.activateDesignation";

    // Employee
    static readonly organizationEmployeeAccess: string = "organization.employee.access";
    static readonly organizationEmployeeCreateEmployee: string = "organization.employee.createEmployee";
    static readonly organizationEmployeeViewEmployees: string = "organization.employee.viewEmployees";
    static readonly organizationEmployeeEditEmployee: string = "organization.employee.editEmployee";
    static readonly organizationEmployeeDeactivateEmployee: string = "organization.employee.deactivateEmployee";
    static readonly organizationEmployeeActivateEmployee: string = "organization.employee.activateEmployee";

    // Employee permission
    static readonly organizationEmployeeViewEmployeePermissions: string = "organization.employee.viewEmployeePermissions";
    static readonly organizationEmployeeEditEmployeePermissions: string = "organization.employee.editEmployeePermissions";

    // Migration
    static readonly organizationMigrationAccess: string = "organization.migration.access";


    /// Services
    // Service
    static readonly servicesServiceAccess: string = "services.service.access";
    static readonly servicesServiceCreateService: string = "services.service.createService";
    static readonly servicesServiceViewServices: string = "services.service.viewServices";
    static readonly servicesServiceEditService: string = "services.service.editService";
    static readonly servicesServiceApproveService: string = "services.service.approveService";
    static readonly servicesServiceDeactivateService: string = "services.service.deactivateService";
    static readonly servicesServiceActivateService: string = "services.service.activateService";

    // Vertical
    static readonly servicesVerticalAccess: string = "services.vertical.access";
    static readonly servicesVerticalCreateVertical: string = "services.vertical.createVertical";
    static readonly servicesVerticalViewVerticals: string = "services.vertical.viewVerticals";
    static readonly servicesVerticalEditVertical: string = "services.vertical.editVertical";
    static readonly servicesVerticalDeactivateVertical: string = "services.vertical.deactivateVertical";
    static readonly servicesVerticalActivateVertical: string = "services.vertical.activateVertical";



    /// Clients
    // Client
    static readonly clientsClientAccess: string = "clients.client.access";
    static readonly clientsClientCreateClient: string = "clients.client.createClient";
    static readonly clientsClientViewClients: string = "clients.client.viewClients";
    static readonly clientsClientEditClient: string = "clients.client.editClient";
    static readonly clientsClientDeactivateClient: string = "clients.client.deactivateClient";
    static readonly clientsClientActivateClient: string = "clients.client.activateClient";

    // Account
    static readonly clientsAccountAccess: string = "clients.account.access";
    static readonly clientsAccountCreateAccount: string = "clients.account.createAccount";
    static readonly clientsAccountViewAccounts: string = "clients.account.viewAccounts";
    static readonly clientsAccountEditAccount: string = "clients.account.editAccount";
    static readonly clientsAccountDeactivateAccount: string = "clients.account.deactivateAccount";
    static readonly clientsAccountActivateAccount: string = "clients.account.activateAccount";

    // Document
    static readonly clientsDocumentAccess: string = "clients.document.access";
    static readonly clientsDocumentCreateDocument: string = "clients.document.createDocument";
    static readonly clientsDocumentViewDocuments: string = "clients.document.viewDocuments";
    static readonly clientsDocumentEditDocument: string = "clients.document.editDocument";
    static readonly clientsDocumentDeactivateDocument: string = "clients.document.deactivateDocument";
    static readonly clientsDocumentActivateDocument: string = "clients.document.activateDocument";


    /// Sales
    // Enquiry
    static readonly salesEnquiryAccess: string = "sales.enquiry.access";
    static readonly salesEnquiryCreateEnquiry: string = "sales.enquiry.createEnquiry";
    static readonly salesEnquiryViewAllEnquiries: string = "sales.enquiry.viewAllEnquiries";
    static readonly salesEnquiryViewOwnEnquiries: string = "sales.enquiry.viewOwnEnquiries";
    static readonly salesEnquiryEditAllEnquiry: string = "sales.enquiry.editAllEnquiries";
    static readonly salesEnquiryEditOwnEnquiry: string = "sales.enquiry.editOwnEnquiries";
    static readonly salesEnquiryDeactivateEnquiry: string = "sales.enquiry.deactivateEnquiry";
    static readonly salesEnquiryActivateEnquiry: string = "sales.enquiry.activateEnquiry";
    static readonly salesEnquiryAssignEmployee: string = "sales.enquiry.assignEmployee";



    /// External
    // Agent
    static readonly externalAgentAccess: string = "external.agent.access";
    static readonly externalAgentCreateAgent: string = "external.agent.createAgent";
    static readonly externalAgentViewAgents: string = "external.agent.viewAgents";
    static readonly externalAgentEditAgent: string = "external.agent.editAgent";
    static readonly externalAgentDeactivateAgent: string = "external.agent.deactivateAgent";
    static readonly externalAgentActivateAgent: string = "external.agent.activateAgent";

    // Vendor
    static readonly externalVendorAccess: string = "external.vendor.access";
    static readonly externalVendorCreateVendor: string = "external.vendor.createVendor";
    static readonly externalVendorViewVendors: string = "external.vendor.viewVendors";
    static readonly externalVendorEditVendor: string = "external.vendor.editVendor";
    static readonly externalVendorDeactivateVendor: string = "external.vendor.deactivateVendor";
    static readonly externalVendorActivateVendor: string = "external.vendor.activateVendor";



    /// Options
    // Country
    static readonly optionsCountryAccess: string = "options.country.access";
    static readonly optionsCountryCreateCountry: string = "options.country.createCountry";
    static readonly optionsCountryViewCountries: string = "options.country.viewCountries";
    static readonly optionsCountryEditCountry: string = "options.country.editCountry";
    static readonly optionsCountryDeactivateCountry: string = "options.country.deactivateCountry";
    static readonly optionsCountryActivateCountry: string = "options.country.activateCountry";

    // Doc Type
    static readonly optionsDocTypeAccess: string = "options.docType.access";
    static readonly optionsDocTypeCreateDocType: string = "options.docType.createDocType";
    static readonly optionsDocTypeViewDocTypes: string = "options.docType.viewDocTypes";
    static readonly optionsDocTypeEditDocType: string = "options.docType.editDocType";
    static readonly optionsDocTypeDeactivateDocType: string = "options.docType.deactivateDocType";
    static readonly optionsDocTypeActivateDocType: string = "options.docType.activateDocType";

    // Reason
    static readonly optionsReasonAccess: string = "options.reason.access";
    static readonly optionsReasonCreateReason: string = "options.reason.createReason";
    static readonly optionsReasonViewReasons: string = "options.reason.viewReasons";
    static readonly optionsReasonEditReason: string = "options.reason.editReason";
    static readonly optionsReasonDeactivateReason: string = "options.reason.deactivateReason";
    static readonly optionsReasonActivateReason: string = "options.reason.activateReason";

    // State
    static readonly optionsStateAccess: string = "options.state.access";
    static readonly optionsStateCreateState: string = "options.state.createState";
    static readonly optionsStateViewStates: string = "options.state.viewStates";
    static readonly optionsStateEditState: string = "options.state.editState";
    static readonly optionsStateDeactivateState: string = "options.state.deactivateState";
    static readonly optionsStateActivateState: string = "options.state.activateState";

    // District
    static readonly optionsDistrictAccess: string = "options.district.access";
    static readonly optionsDistrictCreateDistrict: string = "options.district.createDistrict";
    static readonly optionsDistrictViewDistricts: string = "options.district.viewDistricts";
    static readonly optionsDistrictEditDistrict: string = "options.district.editDistrict";
    static readonly optionsDistrictDeactivateDistrict: string = "options.district.deactivateDistrict";
    static readonly optionsDistrictActivateDistrict: string = "options.district.activateDistrict";

    // Industry
    static readonly optionsIndustryAccess: string = "options.industry.access";
    static readonly optionsIndustryCreateIndustry: string = "options.industry.createIndustry";
    static readonly optionsIndustryViewIndustries: string = "options.industry.viewIndustries";
    static readonly optionsIndustryEditIndustry: string = "options.industry.editIndustry";
    static readonly optionsIndustryDeactivateIndustry: string = "options.industry.deactivateIndustry";
    static readonly optionsIndustryActivateIndustry: string = "options.industry.activateIndustry";

    // Password Sites
    static readonly optionsPasswordSiteAccess: string = "options.passwordSite.access";
    static readonly optionsPasswordSiteCreatePasswordSite: string = "options.passwordSite.createPasswordSite";
    static readonly optionsPasswordSiteViewPasswordSites: string = "options.passwordSite.viewPasswordSites";
    static readonly optionsPasswordSiteEditPasswordSite: string = "options.passwordSite.editPasswordSite";
    static readonly optionsPasswordSiteDeactivatePasswordSite: string = "options.passwordSite.deactivatePasswordSite";
    static readonly optionsPasswordSiteActivatePasswordSite: string = "options.passwordSite.activatePasswordSite";

    // SubIndustry
    static readonly optionsSubIndustryAccess: string = "options.subIndustry.access";
    static readonly optionsSubIndustryCreateSubIndustry: string = "options.subIndustry.createSubIndustry";
    static readonly optionsSubIndustryViewSubIndustries: string = "options.subIndustry.viewSubIndustries";
    static readonly optionsSubIndustryEditSubIndustry: string = "options.subIndustry.editSubIndustry";
    static readonly optionsSubIndustryDeactivateSubIndustry: string = "options.subIndustry.deactivateSubIndustry";
    static readonly optionsSubIndustryActivateSubIndustry: string = "options.subIndustry.activateSubIndustry";

    // Vendor Types
    static readonly optionsVendorTypeAccess: string = "options.vendorType.access";
    static readonly optionsVendorTypeCreateVendorType: string = "options.vendorType.createVendorType";
    static readonly optionsVendorTypeViewVendorTypes: string = "options.vendorType.viewVendorTypes";
    static readonly optionsVendorTypeEditVendorType: string = "options.vendorType.editVendorType";
    static readonly optionsVendorTypeDeactivateVendorType: string = "options.vendorType.deactivateVendorType";
    static readonly optionsVendorTypeActivateVendorType: string = "options.vendorType.activateVendorType";


    /// Work
    // Jobs
    static readonly workJobAccess: string = "work.job.access";
    static readonly workJobCreateJob: string = "work.job.createJob";
    static readonly workJobViewAllJobs: string = "work.job.viewAllJobs";
    static readonly workJobViewOwnJobs: string = "work.job.viewOwnJobs";
    static readonly workJobEditAllJob: string = "work.job.editAllJobs";
    static readonly workJobEditOwnJob: string = "work.job.editOwnJobs";
    static readonly workJobDeactivateJob: string = "work.job.deactivateJob";
    static readonly workJobActivateJob: string = "work.job.activateJob";

    // Tasks
    static readonly workTaskAccess: string = "work.task.access";
    static readonly workTaskCreateTask: string = "work.task.createTask";
    static readonly workTaskViewAllTasks: string = "work.task.viewAllTasks";
    static readonly workTaskViewOwnTasks: string = "work.task.viewOwnTasks";
    static readonly workTaskEditAllTask: string = "work.task.editAllTasks";
    static readonly workTaskEditOwnTask: string = "work.task.editOwnTasks";
    static readonly workTaskDeactivateTask: string = "work.task.deactivateTask";
    static readonly workTaskActivateTask: string = "work.task.activateTask";

}