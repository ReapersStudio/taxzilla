class AppRoutes {
  /// Auth
  static const String boarding = '/';
  static const String login = '/auth/login';
  static const String loginForm = '/auth/loginForm';
  static const String signup = '/auth/signup';
  static const String loginMfaVerify = '/auth/login/MfaVerify';
  static const String mfa = '/auth/mfa';
  static const String forgotPassword = '/auth/forgotPassword';
  static const String forgotPasswordConfirmation =
      '/auth/forgotPassword/confirmation';
  static const String newPassword = '/auth/newPassword';
  static const String totp = '/auth/totp';
  static const String resetPassword = '/auth/resetPassword';
  static const String accountStatus = '/auth/accountStatus';
  static const String verifyUser = '/auth/verifyUser';

  /// Dashboard
  static const String dashboard = '/app';
  static const String overview = '/app/overview';
  static const String configs = '/app/configs';
  static const String reason = '/app/reason';
  static const String docTypes = '/app/docTypes';

  static const String profile = '/app/profile';

  /// 3rd Party
  static const String agents = '/app/external/agents';
  static const String createAgent = '/app/external/agents/create';
  static const String agentDetail = '/app/external/agents/{id}';
  static const String vendors = '/app/organization/vendor';
  static const String vendorsDetail = '/app/organization/vendor/vendorsDetail';
  static const String createVendor = '/app/organization/vendor';

  /// Organization
  static const String branches = '/app/organization/branches';
  static const String branch = '/app/organization/branches/{id}';
  static const String departments = '/app/organization/departments';
  static const String designations = '/app/organization/designations';
  static const String designationDetails =
      '/app/organization/designations/{id}';
  static const String employees = '/app/organization/employees';
  static const String newEmployee = '/app/organization/employee';
  static const String employee = '/app/organization/employees/{id}';

  /// Options
  static const String countries = '/app/options/countries';
  static const String districts = '/app/options/districts';
  static const String states = '/app/options/states';
  static const String industries = '/app/options/industries';
  static const String industryDetail = '/app/options/industries/{id}';
  static const String vendorsType = '/app/options/vendorsType';
  static const String passwordSites = '/app/options/passwordSites';

  /// Client
  static const String accounts = '/app/client/accounts';
  static const String account = '/app/client/accounts/{id}';
  static const String createAccount = '/app/client/createAccount';
  static const String documents = '/app/client/documents';

  static const String documentsOfAccount =
      '/app/client/accounts/{id}/documents';
  static const String documentOfAccount =
      '/app/client/accounts/{id}/documents/{id}';
  static const String fileOfAccount =
      '/app/client/accounts/{id}/documents/{id}/file';

  static const String createClientBasics = '/app/client/createClientBasics';
  static const String clients = '/app/client/clients';
  static const String client = '/app/client/clients/{id}';

  /// Enquiries
  static const String enquiries = '/app/enquiries';
  static const String newEnquiry = '/app/enquiries/create';

  /// Jobs
  // static const String jobs = '/app/jobs';
  static const String createJob = '/app/jobs/create';

  // static const String job = '/app/jobs/{id}';

  /// Service
  static const String services = '/app/services';
  static const String service = '/app/services/{id}';
  static const String newService = '/app/services/new';

  /// User
  static const String createUser = '/app/users/create';

  /// Vertical
  static const String verticals = '/app/verticals';

  /// Tasks
  static const String tasks = '/app/tasks';
  static const String onGoingJobs = '/app/ongoingJobs';
  static const String onGoingJobDetail = '/app/ongoingJobs/{id}';
  static const String taskDetail = '/app/tasks/{id}';
  static const String createTask = '/app/tasks/create';

  ///notifications
  static const String notifications = '/app/notifications';
}
