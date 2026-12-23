class AppEvents {
  static const String refreshBranches = 'refresh_branches';

  static const String enquiryCreated = 'enquiry_created';
  static const String enquiryClosed = 'enquiry_closed';

  static const String jobCreated = 'job_created';
  static const String jobClosed = 'job_closed';
  static const String clearJobHistory = 'clear_job_history';

  static const String taskCreated = 'task_created';
  static const String taskUpdated = 'task_updated';
  static const String clearCreateTask = 'clear_create_task';

  static const String refreshServices = 'refresh_services';
  static const String serviceUpdated = 'service_updated';

  static const String refreshEnquiries = 'refresh_enquiries';

  static const String configsFetched = 'configs_fetched';
  static const String configsUpdated = 'configs_updated';

  static const String documents = 'documents';

  static const String refreshRegistration = 'refresh_registration';

  static const String clearCreateAgent = 'clear_create_agent';
  static const String agentCreated = 'agent_created';
  static const String agentUpdated = 'agent_updated';
  static const String refreshAgentDropdown = 'refresh_agent_dropdown';

  static const String refreshJobs = 'refresh_jobs';

  static const String vendorUpdated = 'vendor_updated';

  static const String designationUpdated = 'designation_updated';

  static const String permissionUpdated = 'permission_updated';

  static const String getClients = 'get_clients';
  static const String getClientsOfAgent = 'get_clients_of_agent';
  static const String clientCreated = 'client_created';
  static const String clearCreateClient = 'clear_create_client';

  static const String getAccounts = 'get_accounts';
  static const String getAccountsOfAgent = 'get_accounts_of_agent';

  static const String getStatesOfCountry = 'get_states_of_country';

  static const String getDistrictsState = 'get_districts_state';

  static const String getSubIndustriesOfIndustry =
      'get_sub_industries_of_industry';

  static const String getServicesOfVertical = 'get_services_of_vertical';

  static const String refreshPasswords = 'refresh_passwords';
  static const String refreshPermissions = 'refresh_permissions';

  /// User
  static const String getUsers = 'getUsers';
  static const String userCreated = 'user_created';

  static const String updatedJobStatus = 'updated_job_status';
}
