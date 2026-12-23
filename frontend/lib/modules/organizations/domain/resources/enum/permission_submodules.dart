enum PermissionSubmodule {
  /// Clients Permission
  ///
  /// Account
  account(
    access: 'clients.account.access',
    activate: 'clients.account.activateAccount',
    create: 'clients.account.createAccount',
    deactivate: 'clients.account.deactivateAccount',
    edit: 'clients.account.editAccount',
    view: 'clients.account.viewAccounts',
  ),

  // Clients
  client(
    access: 'clients.client.access',
    activate: 'clients.client.activateClient',
    create: 'clients.client.createClient',
    deactivate: 'clients.client.deactivateClient',
    edit: 'clients.client.editClient',
    view: 'clients.client.viewClients',
  ),
  // Document
  document(
    access: 'clients.document.access',
    activate: 'clients.document.activateDocument',
    create: 'clients.document.createDocument',
    deactivate: 'clients.document.deactivateDocument',
    edit: 'clients.document.editDocument',
    view: 'clients.document.viewDocuments',
  ),

  // organization
  branch(
    access: 'organization.branch.access',
    activate: 'organization.branch.activateBranch',
    create: 'organization.branch.createBranch',
    deactivate: 'organization.branch.deactivateBranch',
    edit: 'organization.branch.editBranch',
    view: 'organization.branch.viewBranches',
  ),
  department(
    access: 'organization.department.access',
    activate: 'organization.department.activateDepartment',
    create: 'organization.department.createDepartment',
    deactivate: 'organization.department.deactivateDepartment',
    edit: 'organization.department.editDepartment',
    view: 'organization.department.viewDepartments',
  ),
  designation(
    access: 'organization.designation.access',
    activate: 'organization.designation.activateDesignation',
    create: 'organization.designation.createDesignation',
    deactivate: 'organization.designation.deactivateDesignation',
    edit: 'organization.designation.editDesignations',
    view: 'organization.designation.viewDesignations',
  ),
  employee(
    access: 'organization.employee.access',
    activate: 'organization.employee.activateEmployee',
    create: 'organization.employee.createEmployee',
    deactivate: 'organization.employee.deactivateEmployee',
    edit: 'organization.employee.editEmployee',
    view: 'organization.employee.viewEmployees',
    viewEmployeePermissions: 'organization.employee.viewEmployeePermissions',
    editEmployeePermissions: 'organization.employee.editEmployeePermissions',
  ),
  config(
    access: 'organization.config.access',
    editPrefixes: 'organization.config.editPrefixes',
    editRoles: 'organization.config.editRoles',
    editQuoteOfTheDay: 'organization.config.editQuoteOfTheDay',
    manageTaskStatus: 'organization.config.manageTaskStatus',
  ),
  migration(
    access: 'organization.migration.access',
  ),

  // services
  service(
    access: 'services.service.access',
    activate: 'services.service.activateService',
    approve: 'services.service.approveService',
    create: 'services.service.createService',
    deactivate: 'services.service.deactivateService',
    edit: 'services.service.editService',
    view: 'services.service.viewServices',
  ),
  vertical(
    access: 'services.vertical.access',
    activate: 'services.vertical.activateVertical',
    create: 'services.vertical.createVertical',
    deactivate: 'services.vertical.deactivateVertical',
    edit: 'services.vertical.editVertical',
    view: 'services.vertical.viewVerticals',
  ),

  // external
  agent(
    access: 'external.agent.access',
    activate: 'external.agent.activateAgent',
    create: 'external.agent.createAgent',
    deactivate: 'external.agent.deactivateAgent',
    edit: 'external.agent.editAgent',
    view: 'external.agent.viewAgents',
  ),
  vendor(
    access: 'external.vendor.access',
    activate: 'external.vendor.activateVendor',
    create: 'external.vendor.createVendor',
    deactivate: 'external.vendor.deactivateVendor',
    edit: 'external.vendor.editVendor',
    view: 'external.vendor.viewVendors',
  ),

  // options
  country(
    access: 'options.country.access',
    activate: 'options.country.activateCountry',
    create: 'options.country.createCountry',
    deactivate: 'options.country.deactivateCountry',
    edit: 'options.country.editCountry',
    view: 'options.country.viewCountries',
  ),
  docType(
    access: 'options.docType.access',
    activate: 'options.docType.activateDocType',
    create: 'options.docType.createDocType',
    deactivate: 'options.docType.deactivateDocType',
    edit: 'options.docType.editDocType',
    view: 'options.docType.viewDocTypes',
  ),
  district(
    access: 'options.district.access',
    activate: 'options.district.activateDistrict',
    create: 'options.district.createDistrict',
    deactivate: 'options.district.deactivateDistrict',
    edit: 'options.district.editDistrict',
    view: 'options.district.viewDistricts',
  ),
  state(
    access: 'options.state.access',
    activate: 'options.state.activateState',
    create: 'options.state.createState',
    deactivate: 'options.state.deactivateState',
    edit: 'options.state.editState',
    view: 'options.state.viewStates',
  ),

  industry(
    access: 'options.industry.access',
    activate: 'options.industry.activateIndustry',
    create: 'options.industry.createIndustry',
    deactivate: 'options.industry.deactivateIndustry',
    edit: 'options.industry.editIndustry',
    view: 'options.industry.viewIndustries',
  ),
  subIndustry(
    access: 'options.subIndustry.access',
    activate: 'options.subIndustry.activateSubIndustry',
    create: 'options.subIndustry.createSubIndustry',
    deactivate: 'options.subIndustry.deactivateSubIndustry',
    edit: 'options.subIndustry.editSubIndustry',
    view: 'options.subIndustry.viewSubIndustries',
  ),
  reason(
    access: 'options.reason.access',
    activate: 'options.reason.activateReason',
    create: 'options.reason.createReason',
    deactivate: 'options.reason.deactivateReason',
    edit: 'options.reason.editReason',
    view: 'options.reason.viewReasons',
  ),
  vendorType(
    access: 'options.vendorType.access',
    activate: 'options.vendorType.activateVendorType',
    create: 'options.vendorType.createVendorType',
    deactivate: 'options.vendorType.deactivateVendorType',
    edit: 'options.vendorType.editVendorType',
    view: 'options.vendorType.viewVendorTypes',
  ),
  passwordSite(
    access: 'options.passwordSite.access',
    activate: 'options.passwordSite.activatePasswordSite',
    create: 'options.passwordSite.createPasswordSite',
    deactivate: 'options.passwordSite.deactivatePasswordSite',
    edit: 'options.passwordSite.editPasswordSite',
    view: 'options.passwordSite.viewPasswordSites',
  ),

  // sales
  enquiry(
    access: 'sales.enquiry.access',
    activate: 'sales.enquiry.activateEnquiry',
    create: 'sales.enquiry.createEnquiry',
    deactivate: 'sales.enquiry.deactivateEnquiry',
    edit: 'sales.enquiry.editAllEnquiries',
    editOwn: 'sales.enquiry.editOwnEnquiries',
    view: 'sales.enquiry.viewAllEnquiries',
    viewOwn: 'sales.enquiry.viewOwnEnquiries',
    assignEmployee: 'sales.enquiry.assignEmployee',
  ),
  // work
  task(
    access: 'work.task.access',
    activate: 'work.task.activateTask',
    create: 'work.task.createTask',
    deactivate: 'work.task.deactivateTask',
    edit: 'work.task.editAllTasks',
    view: 'work.task.viewAllTasks',
    editOwn: 'work.task.editOwnTasks',
    viewOwn: 'work.task.viewOwnTasks',
  ),
  job(
    access: 'work.job.access',
    activate: 'work.job.activateJob',
    create: 'work.job.createJob',
    deactivate: 'work.job.deactivateJob',
    edit: 'work.job.editAllJobs',
    view: 'work.job.viewAllJobs',
    editOwn: 'work.job.editOwnJobs',
    viewOwn: 'work.job.viewOwnJobs',
  );

  const PermissionSubmodule({
    required this.access,
    this.activate,
    this.create,
    this.deactivate,
    this.edit,
    this.view,
    this.assignEmployee,
    this.editPrefixes,
    this.editRoles,
    this.editQuoteOfTheDay,
    this.approve,
    this.editEmployeePermissions,
    this.viewEmployeePermissions,
    this.manageTaskStatus,
    this.editOwn,
    this.viewOwn,
  });

  final String access;
  final String? create;
  final String? view;
  final String? edit;
  final String? activate;
  final String? deactivate;
  final String? viewOwn;
  final String? editOwn;

  // only for Enquiry
  final String? assignEmployee;

  // only for Configs
  final String? editQuoteOfTheDay;
  final String? editPrefixes;
  final String? manageTaskStatus;
  final String? editRoles;

  final String? approve;

  /// only for Employee
  final String? editEmployeePermissions;
  final String? viewEmployeePermissions;
}
