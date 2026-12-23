class ApiRoutes {
  // Base URL - Pass via --dart-define=BASE_URL=your_url
  static const String baseUrl = String.fromEnvironment(
    'BASE_URL',
    defaultValue: 'https://stag.api.taxzilla.in/v1',
  );

  // Derived Socket Base (Automatic)
  static String get _baseHost => baseUrl.replaceAll('/v1', '');

  static const String health = '/health';

  // Accounts
  static const String accounts = '/accounts';
  static const String accountsWithId = '/accounts/{id}';
  static const String activateAccount = '/accounts/{id}/activate';
  static const String deactivateAccount = '/accounts/{id}/deactivate';
  static const String updateAccountsDP = '/accounts/{id}/profilePicture';

  // Agents
  static const String agents = '/agents';
  static const String agentsForUser = '/agents/forUser';
  static const String agentWithId = '/agents/{id}';
  static const String activateAgent = '/agents/{id}/activate';
  static const String deactivateAgent = '/agents/{id}/deactivate';
  static const String transferAgent = '/agents/{id}/transfer-clients';

  // Auth
  static const String registerUser = '/auth/register';
  static const String resolveAuthUsername = '/auth/resolve-username';

  // Branch
  static const String activateBranch = '/branches/{id}/activate';
  static const String branch = '/branches';
  static const String branchWithId = '/branches/{id}';
  static const String deactivateBranch = '/branches/{id}/deactivate';

  // Client
  static const String accountsOfClient = '/clients/{id}/accounts';
  static const String activateClient = '/clients/{id}/activate';
  static const String clients = '/clients';
  static const String clientsForUser = '/clients/forUser';
  static const String clientsWithId = '/clients/{id}';
  static const String deactivateClient = '/clients/{id}/deactivate';

  // Configs
  static const String configs = '/configs';
  static const String updateQuoteOfTheDay = '/configs/quoteOfTheDay';
  static const String updatePrefixes = '/configs/prefixes';
  static const String updateRoles = '/configs/roles';
  static const String createTaskStatus = '/configs/taskStatus';
  static const String taskStatusWithId = '/configs/taskStatus/{id}';
  static const String activateTaskStatus = '/configs/taskStatus/{id}/activate';

  // Country
  static const String activateCountry = '/options/countries/{id}/activate';
  static const String countries = '/options/countries';
  static const String countriesWithId = '/options/countries/{id}';
  static const String deactivateCountry = '/options/countries/{id}/deactivate';

  // Department
  static const String activateDepartment = '/departments/{id}/activate';
  static const String deactivateDepartment = '/departments/{id}/deactivate';
  static const String departments = '/departments';
  static const String departmentWithId = '/departments/{id}';

  // Designation
  static const String activateDesignation = '/designations/{id}/activate';
  static const String applyDesignationPermissions =
      '/employees/applyDesignationPermissions';
  static const String deactivateDesignation = '/designations/{id}/deactivate';
  static const String designations = '/designations';
  static const String designationWithId = '/designations/{id}';
  static const String designationPermission = '/designations/{id}/permissions';

  //vendor
  static const String vendors = '/vendors';
  static const String vendorWithId = '/vendors/{id}';
  static const String activateVendor = '/vendors/{id}/activate';
  static const String deactivateVendor = '/vendors/{id}/deactivate';
  static const String vendorsForUser = '/vendors/forUser';

  // District
  static const String activateDistrict = '/options/districts/{id}/activate';
  static const String deactivateDistrict = '/options/districts/{id}/deactivate';
  static const String districts = '/options/districts';
  static const String districtWithId = '/options/districts/{id}';

  // Documents
  static const String createFile = '/documents/files';
  static const String createFolder = '/documents/folder';
  static const String documents = '/documents';
  static const String downloadDocument = '/documents/{id}/download';
  static const String documentWithId = '/documents/{id}';
  static const String approveDocument = '/documents/{id}/approve';
  static const String rejectDocument = '/documents/{id}/reject';

  // Employee
  static const String activateEmployee = '/employees/{id}/activate';
  static const String applyDesignation =
      '/employees/{id}/permissions/applyDesignation';
  static const String activateEnquiry = '/enquiries/{id}/activate';
  static const String permissions = '/employees/{id}/permissions';
  static const String deactivateEmployee = '/employees/{id}';
  static const String employees = '/employees';
  static const String employeeWithId = '/employees/{id}';
  static const String employeesForUser = '/employee/forUser';

  // Enquiry
  static const String addNote = '/enquiries/{id}/note';
  static const String assignEmployee = '/enquiries/{id}/assignEmployee';
  static const String changeStatus = '/enquiries/{id}/status';
  static const String deactivateEnquiry = '/enquiries/{id}/deactivate';
  static const String enquiries = '/enquiries';
  static const String enquiriesWithId = '/enquiries/{id}';
  static const String updateFollowUpDate = '/enquiries/{id}/followup';

  // Industry
  static const String activateIndustry = '/options/industries/{id}/activate';
  static const String deactivateIndustry =
      '/options/industries/{id}/deactivate';
  static const String industries = '/options/industries';
  static const String industriesWithId = '/options/industries/{id}';

  // Job
  static const String jobs = '/jobs';
  static const String jobFollowUp = '/jobs/{id}/followUp';
  static const String jobStatus = '/jobs/{id}/status';
  static const String activateJob = '/jobs/{id}/activate';
  static const String deactivateJob = '/jobs/{id}/deactivate';
  static const String jobsWithId = '/jobs/{id}';
  static const String addJobNote = '/jobs/{id}/note';

  /// Compliant Jobs
  static const String compliantJobs = '/jobs/{jobId}/compliant';
  static const String addCompliantJob = '/jobs/{jobId}/compliant/service';
  static const String compliantJobsWithId =
      '/jobs/{jobId}/compliant/{compliantJobId}';

  // Tasks
  static const String tasks = '/tasks';
  static const String taskStatus = '/tasks/{id}/status';
  static const String activateTask = '/tasks/{id}/activate';
  static const String deactivateTask = '/tasks/{id}/deactivate';
  static const String tasksWithId = '/tasks/{id}';
  static const String addTaskNote = '/tasks/{id}/note';

  // Password-Sites
  static const String passwordSites = '/password-sites';
  static const String passwordSiteWithId = '/password-sites/{id}';
  static const String activatePasswordSite = '/password-sites/{id}/activate';
  static const String deactivatePasswordSite =
      '/password-sites/{id}/deactivate';

  // Reason
  static const String reasons = '/options/reasons';
  static const String reasonsWithId = '/options/reasons/{id}';
  static const String deactivateReason = '/options/reasons/{id}/deactivate';
  static const String activateReason = '/options/reasons/{id}/activate';

  // Service
  static const String approveService = '/services/{id}/approve';
  static const String rejectService = '/services/{id}/reject';
  static const String activateService = '/services/{id}/activate';
  static const String deactivateService = '/services/{id}/deactivate';
  static const String services = '/services';
  static const String servicesWithId = '/services/{id}';
  static const String servicePricing = '/services/{id}/pricing';
  static const String compliantService = '/services/{id}/compliant';
  static const String calculateRecurrence = '/services/{id}/next-recurrence';

  // State
  static const String activateState = '/options/states/{id}/activate';
  static const String deactivateState = '/options/states/{id}/deactivate';
  static const String states = '/options/states';
  static const String statesWithId = '/options/states/{id}';

  // Sub-Industry
  static const String activateSubIndustry =
      '/options/sub-industries/{id}/activate';
  static const String deactivateSubIndustry =
      '/options/sub-industries/{id}/deactivate';
  static const String subIndustries = '/options/sub-industries';
  static const String subIndustriesWithId = '/options/sub-industries/{id}';

  // Jobs
  static String get jobsSocket => '$_baseHost/jobs';

  // Non-Operational Tasks
  static String get tasksSocket => '$_baseHost/tasks';

  // Notifications
  static String get notifications => '$_baseHost/notifications';

  // Users
  static const String users = '/users';
  static const String userWithId = '/users/{id}';
  static const String updateUserContactInfo = '/users/{id}/contact';
  static const String updateVerificationStatus =
      '/users/{id}/verificationStatus';
  static const String resetPassword = '/users/{id}/resetPassword';
  static const String approveUser = '/users/{id}/approve';
  static const String rejectUser = '/users/{id}/reject';

  // Registration
  static const String registrations = '/registrations';
  static const String registrationsWithId = '/registrations/{id}';
  static const String approveRegistration = '/registrations/{id}/approve';
  static const String rejectRegistration = '/registrations/{id}/reject';

  // FCM
  static const String fcmToken = '/users/{id}/fcmTokens';

  // Vertical
  static const String activateVertical = '/options/verticals/{id}/activate';
  static const String deactivateVertical = '/options/verticals/{id}/deactivate';
  static const String verticals = '/options/verticals';
  static const String verticalWithId = '/options/verticals/{id}';

  //VendorTypes
  static const String vendorTypes = '/options/vendor-types';
  static const String vendorTypeWithId = '/options/vendor-types/{id}';
  static const String deactivateVendorType =
      '/options/vendor-types/{id}/deactivate';
  static const String activateVendorType =
      '/options/vendor-types/{id}/activate';

  //Doc-Types
  static const String docTypes = '/options/doc-types';
  static const String docTypeWithId = '/options/doc-types/{id}';
  static const String deactivateDocType = '/options/doc-types/{id}/deactivate';
  static const String activateDocType = '/options/doc-types/{id}/activate';

  //Required Documents
  static const String requiredDocuments = '/required-docs/{id}';
}
