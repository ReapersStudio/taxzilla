import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/presentation/bindings/accounts_bindings.dart';
import 'package:taxzilla_app/modules/client/presentation/bindings/client_bindings.dart';
import 'package:taxzilla_app/modules/client/presentation/bindings/industry_bindings.dart';
import 'package:taxzilla_app/modules/client/presentation/bindings/sub_industry_bindings.dart';
import 'package:taxzilla_app/modules/client/presentation/pages/account/account_detail_page.dart';
import 'package:taxzilla_app/modules/client/presentation/pages/account/accounts_page.dart';
import 'package:taxzilla_app/modules/client/presentation/pages/account/widget/create_account_page.dart';
import 'package:taxzilla_app/modules/client/presentation/pages/clients/client_detail_page.dart';
import 'package:taxzilla_app/modules/client/presentation/pages/clients/clients_page.dart';
import 'package:taxzilla_app/modules/client/presentation/pages/clients/widget/create_client_page.dart';
import 'package:taxzilla_app/modules/configs/presentation/bindings/configs_bindings.dart';
import 'package:taxzilla_app/modules/configs/presentation/pages/configs_page.dart';
import 'package:taxzilla_app/modules/document/presentation/binding/document_bindings.dart';
import 'package:taxzilla_app/modules/document/presentation/pages/documents_of_account_page.dart';
import 'package:taxzilla_app/modules/document/presentation/pages/documents_page.dart';
import 'package:taxzilla_app/modules/document/presentation/pages/widget/document_list_page.dart';
import 'package:taxzilla_app/modules/document/presentation/pages/widget/document_view_page.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/bindings/enquiry_bindings.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/pages/create_enquiry/create_enquiry_page.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/pages/enquiries/enquiries_page.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/pages/enquiry_detail/enquiry_detail_page.dart';
import 'package:taxzilla_app/modules/external/presentation/bindings/agent_bindings.dart';
import 'package:taxzilla_app/modules/external/presentation/pages/agent_detail/agent_detail_page.dart';
import 'package:taxzilla_app/modules/external/presentation/pages/agents/agents_page.dart';
import 'package:taxzilla_app/modules/external/presentation/pages/agents/widget/create_agent_page.dart';
import 'package:taxzilla_app/modules/home/presentation/binding/dashboard_binding.dart';
import 'package:taxzilla_app/modules/home/presentation/binding/notification_binding.dart';
import 'package:taxzilla_app/modules/users/presentation/bindings/users_binding.dart';
import 'package:taxzilla_app/modules/home/presentation/pages/overview/overview_page.dart';
import 'package:taxzilla_app/modules/home/presentation/widgets/notification_page.dart';
import 'package:taxzilla_app/modules/jobs/presentation/bindings/jobs_bindings.dart';
import 'package:taxzilla_app/modules/jobs/presentation/pages/widgets/create_job_page.dart';
import 'package:taxzilla_app/modules/options/presentation/bindings/countries_bindings.dart';
import 'package:taxzilla_app/modules/options/presentation/bindings/districts_bindings.dart';
import 'package:taxzilla_app/modules/options/presentation/bindings/doc_types_bindings.dart';
import 'package:taxzilla_app/modules/options/presentation/bindings/reasons_bindings.dart';
import 'package:taxzilla_app/modules/options/presentation/bindings/states_bindings.dart';
import 'package:taxzilla_app/modules/options/presentation/bindings/vendor_type_bindings.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/countries/countries_page.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/districts/districts_page.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/doc_types/doc_types_page.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/industry/industries_page.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/industry/industry_detail_page.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/reasons/reason_page.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/states/states_page.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/vendors_type/vendor_types_page.dart';
import 'package:taxzilla_app/modules/organizations/presentation/bindings/branch_bindings.dart';
import 'package:taxzilla_app/modules/organizations/presentation/bindings/department_bindings.dart';
import 'package:taxzilla_app/modules/organizations/presentation/bindings/designation_bindings.dart';
import 'package:taxzilla_app/modules/organizations/presentation/bindings/employee_bindings.dart';
import 'package:taxzilla_app/modules/organizations/presentation/bindings/employee_drop_down_bindings.dart';
import 'package:taxzilla_app/modules/organizations/presentation/bindings/permission_bindings.dart';
import 'package:taxzilla_app/modules/organizations/presentation/bindings/vendors_bindings.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/branch_detail/branch_page.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/branches/branches_page.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/departments/departments_page.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/designation_detail/designation_detail_page.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/designations/designations_page.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employee_detail/employee_detail_page.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employees/employees_page.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employees/widgets/create_employee_page.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/vendor/create_vendors/create_vendor_card.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/vendor/vendor_detail/vendor_detail_page.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/vendor/vendors_page.dart';
import 'package:taxzilla_app/modules/passwords/presentation/bindings/password_sites_bindings.dart';
import 'package:taxzilla_app/modules/passwords/presentation/pages/password_sites/password_sites_page.dart';
import 'package:taxzilla_app/modules/profile/presentation/binding/profile_binding.dart';
import 'package:taxzilla_app/modules/profile/presentation/pages/profile_page.dart';
import 'package:taxzilla_app/modules/services/presentation/bindings/required_docs_bindings.dart';
import 'package:taxzilla_app/modules/services/presentation/bindings/service_bindings.dart';
import 'package:taxzilla_app/modules/services/presentation/bindings/verticals_bindings.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/create_service/create_service_page.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/service_detail/service_detail_page.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/services/services_page.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/vertical/verticals_page.dart';
import 'package:taxzilla_app/modules/tasks/presentation/bindings/tasks_binding.dart';
import 'package:taxzilla_app/modules/tasks/presentation/pages/create_task/create_task_page.dart';
import 'package:taxzilla_app/modules/jobs/presentation/pages/ongoing/ongoing_jobs_page.dart';
import 'package:taxzilla_app/modules/jobs/presentation/pages/ongoing_detail/ongoing_task_detail_page.dart';
import 'package:taxzilla_app/modules/tasks/presentation/pages/task_detail/task_detail_page.dart';
import 'package:taxzilla_app/modules/tasks/presentation/pages/tasks/tasks_page.dart';
import 'package:taxzilla_app/modules/users/presentation/create_user_page.dart';
import 'package:taxzilla_app/shared/presentation/bindings/filter_bindings.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_routes.dart';
import 'package:taxzilla_app/shared/presentation/widgets/app_wrapper.dart';

final List<Bindings> jobsBindings = [
  DocumentBindings(),
  AgentBindings(),
  IndustryBindings(),
  ClientBindings(),
  AccountsBindings(),
  VerticalBindings(),
  ServiceBindings(),
  DepartmentBindings(),
  DesignationBindings(),
  CountriesBindings(),
  StatesBindings(),
  DistrictsBindings(),
  BranchBindings(),
  EmployeeBindings(),
  EmployeeDropdownBindings(),
  ConfigsBindings(),
  JobsBindings(),
  TasksBinding(),
  ReasonsBindings(),
];

Route<dynamic>? onGenerateRoute(RouteSettings settings) {
  debugPrint('onGenerateRoute for ${settings.name}');
  String path = Uri.parse(settings.name!).path;
  if (path.endsWith('/') && path.length > 1) {
    path = path.substring(0, path.length - 1);
  }
  Get.routing.args = settings.arguments;

  if (path.contains('${AppRoutes.accounts}/')) {
    if (path.contains('file')) {
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.fileOfAccount,
        title: 'PDF',
        page: () => const AppWrapper(child: DocumentViewPage()),
        bindings: [
          DashboardBindings(),
          DocumentBindings(),
        ],
        settings: settings,
      );
    }

    if (path.contains('documents/')) {
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.documentOfAccount,
        title: 'Document',
        page: () => const AppWrapper(child: DocumentListPage()),
        bindings: [
          DashboardBindings(),
          DocumentBindings(),
        ],
        settings: settings,
      );
    }

    if (path.contains('documents')) {
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.documentsOfAccount,
        title: 'Documents Of Account',
        page: () => const AppWrapper(child: DocumentsOfAccountPage()),
        bindings: [
          ReasonsBindings(),
          AgentBindings(),
          EmployeeBindings(),
          EmployeeDropdownBindings(),
          AccountsBindings(),
          DashboardBindings(),
          DocumentBindings(),
        ],
        settings: settings,
      );
    }

    return GetPageRoute<dynamic>(
      routeName: AppRoutes.account,
      title: 'Account',
      page: () => const AppWrapper(child: AccountDetailPage()),
      bindings: [
        CountriesBindings(),
        StatesBindings(),
        DistrictsBindings(),
        IndustryBindings(),
        DepartmentBindings(),
        DesignationBindings(),
        BranchBindings(),
        ClientBindings(),
        EmployeeBindings(),
        EmployeeDropdownBindings(),
        ReasonsBindings(),
        AgentBindings(),
        SubIndustryBindings(),
        AccountsBindings(),
        PasswordSitesBindings(),
      ],
      settings: settings,
    );
  }

  if (path.contains('${AppRoutes.branches}/')) {
    return GetPageRoute<dynamic>(
      routeName: AppRoutes.branch,
      title: 'Branch',
      page: () => const AppWrapper(child: BranchPage()),
      bindings: [
        EmployeeBindings(),
        EmployeeDropdownBindings(),
        CountriesBindings(),
        StatesBindings(),
        DistrictsBindings(),
        BranchBindings(),
      ],
      settings: settings,
    );
  }

  if (path.contains('${AppRoutes.enquiries}/')) {
    if (path.contains('create')) {
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.newEnquiry,
        title: 'New Enquiries',
        page: () => const AppWrapper(child: CreateEnquiryPage()),
        bindings: [
          CountriesBindings(),
          StatesBindings(),
          DistrictsBindings(),
          IndustryBindings(),
          ClientBindings(),
          AgentBindings(),
          EmployeeBindings(),
          EmployeeDropdownBindings(),
          AccountsBindings(),
          VerticalBindings(),
          ServiceBindings(),
          DepartmentBindings(),
          DesignationBindings(),
          BranchBindings(),
          ReasonsBindings(),
          EnquiryBindings(),
        ],
        settings: settings,
      );
    }

    return GetPageRoute<dynamic>(
      routeName: AppRoutes.enquiries,
      title: 'Enquiry',
      page: () => const AppWrapper(child: EnquiryDetailPage()),
      bindings: [
        CountriesBindings(),
        StatesBindings(),
        DistrictsBindings(),
        IndustryBindings(),
        ClientBindings(),
        AgentBindings(),
        EmployeeBindings(),
        EmployeeDropdownBindings(),
        AccountsBindings(),
        VerticalBindings(),
        ServiceBindings(),
        BranchBindings(),
        DepartmentBindings(),
        DesignationBindings(),
        ReasonsBindings(),
        EnquiryBindings(),
      ],
      settings: settings,
    );
  }

  if (path.contains('${AppRoutes.clients}/')) {
    return GetPageRoute<dynamic>(
      routeName: AppRoutes.client,
      title: 'Client',
      page: () => const AppWrapper(child: ClientDetailPage()),
      bindings: [
        CountriesBindings(),
        StatesBindings(),
        DistrictsBindings(),
        IndustryBindings(),
        EmployeeBindings(),
        EmployeeDropdownBindings(),
        ReasonsBindings(),
        AgentBindings(),
        AccountsBindings(),
        ClientBindings(),
      ],
      settings: settings,
    );
  }

  if (path.contains('${AppRoutes.employees}/')) {
    return GetPageRoute<dynamic>(
      routeName: AppRoutes.employee,
      title: 'Employee',
      page: () => const AppWrapper(child: EmployeeDetailPage()),
      bindings: [
        BranchBindings(),
        CountriesBindings(),
        DistrictsBindings(),
        StatesBindings(),
        DesignationBindings(),
        DepartmentBindings(),
        EmployeeBindings(),
        EmployeeDropdownBindings(),
      ],
      settings: settings,
    );
  }

  if (path.contains('${AppRoutes.services}/')) {
    if (path.contains('new')) {
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.newService,
        title: 'New Services',
        page: () => const AppWrapper(child: CreateServicePage()),
        bindings: [
          EmployeeBindings(),
          EmployeeDropdownBindings(),
          PasswordSitesBindings(),
          ServiceBindings(),
          VerticalBindings(),
        ],
        settings: settings,
      );
    }

    return GetPageRoute<dynamic>(
      routeName: AppRoutes.service,
      title: 'Service',
      page: () => const AppWrapper(child: ServiceDetailPage()),
      bindings: [
        BranchBindings(),
        CountriesBindings(),
        DistrictsBindings(),
        StatesBindings(),
        DesignationBindings(),
        DepartmentBindings(),
        EmployeeBindings(),
        EmployeeDropdownBindings(),
        DocTypesBindings(),
        RequiredDocsBindings(),
        PasswordSitesBindings(),
        ServiceBindings(),
      ],
      settings: settings,
    );
  }

  if (path.contains('${AppRoutes.industries}/')) {
    return GetPageRoute<dynamic>(
      routeName: AppRoutes.industries,
      title: 'Industry Details',
      page: () => const AppWrapper(child: IndustryDetailPage()),
      binding: IndustryBindings(),
      settings: settings,
    );
  }

  if (path.contains('${AppRoutes.tasks}/')) {
    if (path.contains('create')) {
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.createTask,
        title: 'Create Task',
        page: () => const AppWrapper(child: CreateTaskPage()),
        bindings: [
          DocumentBindings(),
          AgentBindings(),
          IndustryBindings(),
          ClientBindings(),
          AccountsBindings(),
          VerticalBindings(),
          ServiceBindings(),
          DepartmentBindings(),
          DesignationBindings(),
          CountriesBindings(),
          StatesBindings(),
          DistrictsBindings(),
          BranchBindings(),
          EmployeeBindings(),
          EmployeeDropdownBindings(),
          ConfigsBindings(),
          TasksBinding(),
          ReasonsBindings(),
          TasksBinding(),
        ],
        settings: settings,
      );
    }

    return GetPageRoute<dynamic>(
      routeName: AppRoutes.taskDetail,
      title: 'Task Details',
      page: () => const AppWrapper(child: TaskDetailPage()),
      bindings: [
        DocumentBindings(),
        AgentBindings(),
        IndustryBindings(),
        ClientBindings(),
        AccountsBindings(),
        VerticalBindings(),
        ServiceBindings(),
        DepartmentBindings(),
        DesignationBindings(),
        CountriesBindings(),
        StatesBindings(),
        DistrictsBindings(),
        BranchBindings(),
        EmployeeBindings(),
        EmployeeDropdownBindings(),
        ConfigsBindings(),
        TasksBinding(),
        ReasonsBindings(),
        TasksBinding(),
      ],
      settings: settings,
    );
  }

  if (path.contains('${AppRoutes.onGoingJobs}/')) {
    return GetPageRoute<dynamic>(
      routeName: AppRoutes.onGoingJobDetail,
      title: 'Task Details',
      page: () => const AppWrapper(child: OngoingTaskDetailPage()),
      bindings: [
        DocumentBindings(),
        AgentBindings(),

        IndustryBindings(),
        ClientBindings(),
        AccountsBindings(),
        VerticalBindings(),
        ServiceBindings(),
        DepartmentBindings(),
        DesignationBindings(),
        CountriesBindings(),
        StatesBindings(),
        DistrictsBindings(),
        BranchBindings(),
        EmployeeBindings(),
        EmployeeDropdownBindings(),
        ConfigsBindings(),
        // JobsBindings(),
        ReasonsBindings(),
        TasksBinding(),
      ],
      settings: settings,
    );
  }

  if (path.contains('${AppRoutes.vendors}/')) {
    if (path.contains('create')) {
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.createVendor,
        title: 'Create Vendor',
        page: () => const AppWrapper(child: CreateVendorCard()),
        bindings: [
          VendorsBindings(),
        ],
        settings: settings,
      );
    }
    return GetPageRoute<dynamic>(
      routeName: AppRoutes.vendorsDetail,
      title: 'Vendor Details',
      page: () => const AppWrapper(child: VendorDetailPage()),
      bindings: [
        VendorsBindings(),
      ],
      settings: settings,
    );
  }

  if (path.contains('${AppRoutes.agents}/')) {
    if (path.contains('create')) {
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.createAgent,
        title: 'Create Agent',
        page: () => const AppWrapper(child: CreateAgentPage()),
        bindings: [
          CountriesBindings(),
          StatesBindings(),
          DistrictsBindings(),
          BranchBindings(),
          DepartmentBindings(),
          DesignationBindings(),
          EmployeeBindings(),
          EmployeeDropdownBindings(),
          AgentBindings(),
        ],
        settings: settings,
      );
    }
    return GetPageRoute<dynamic>(
      routeName: AppRoutes.agentDetail,
      title: 'Agent Details',
      page: () => const AppWrapper(child: AgentDetailPage()),
      bindings: [
        CountriesBindings(),
        AgentBindings(),
      ],
      settings: settings,
    );
  }

  if (path.contains('${AppRoutes.designations}/')) {
    return GetPageRoute<dynamic>(
      routeName: AppRoutes.designationDetails,
      title: 'Designation Details',
      page: () => const AppWrapper(child: DesignationDetailPage()),
      bindings: [
        PermissionBindings(),
        DesignationBindings(),
      ],
      settings: settings,
    );
  }

  switch (path) {
    case AppRoutes.overview:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.overview,
        title: 'Overview',
        page: () => const AppWrapper(child: OverviewPage()),
        bindings: [
          JobsBindings(),
          TasksBinding(),
          DashboardBindings(),
          UsersBindings(),
          ProfileBindings(),
          ReasonsBindings(),
        ],
        settings: settings,
      );
    case AppRoutes.dashboard:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.overview,
        title: 'Overview',
        page: () => const AppWrapper(child: OverviewPage()),
        bindings: [
          JobsBindings(),
          TasksBinding(),
          DashboardBindings(),
          UsersBindings(),
          ProfileBindings(),
          ReasonsBindings(),
        ],
        settings: settings,
      );
    case AppRoutes.configs:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.configs,
        title: 'Configs',
        page: () => const AppWrapper(child: ConfigsPage()),
        bindings: [
          ConfigsBindings(),
        ],
        settings: settings,
      );
    case AppRoutes.reason:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.reason,
        title: 'Reasons',
        page: () => const AppWrapper(child: ReasonPage()),
        settings: settings,
        bindings: [ReasonsBindings()],
      );

    case AppRoutes.docTypes:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.docTypes,
        title: 'Document Types',
        page: () => const AppWrapper(child: DocTypesPage()),
        settings: settings,
        bindings: [
          DocumentBindings(),
          DocTypesBindings(),
        ],
      );

    case AppRoutes.documents:
      return GetPageRoute<dynamic>(
          routeName: AppRoutes.documents,
          title: 'Documents',
          page: () => const AppWrapper(child: DocumentsPage()),
          settings: settings,
          bindings: [
            DocumentBindings(),
            CountriesBindings(),
            StatesBindings(),
            DistrictsBindings(),
            IndustryBindings(),
            DepartmentBindings(),
            DesignationBindings(),
            BranchBindings(),
            EmployeeBindings(),
            EmployeeDropdownBindings(),
            ClientBindings(),
            ReasonsBindings(),
            AgentBindings(),
            SubIndustryBindings(),
            AccountsBindings(),
          ]);

    case AppRoutes.tasks:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.tasks,
        title: 'Tasks',
        page: () => const AppWrapper(child: TasksPage()),
        bindings: [
          DocumentBindings(),
          AgentBindings(),

          IndustryBindings(),
          ClientBindings(),
          AccountsBindings(),
          VerticalBindings(),
          ServiceBindings(),
          DepartmentBindings(),
          DesignationBindings(),
          CountriesBindings(),
          StatesBindings(),
          DistrictsBindings(),
          BranchBindings(),
          EmployeeBindings(),
          EmployeeDropdownBindings(),
          ConfigsBindings(),
          // JobsBindings(),
          ReasonsBindings(),
          TasksBinding(),
        ],
        settings: settings,
      );

    case AppRoutes.createJob:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.createJob,
        title: 'Create Job',
        page: () => const AppWrapper(child: CreateJobPage()),
        bindings: [
          AgentBindings(),
          IndustryBindings(),
          ClientBindings(),
          AccountsBindings(),
          VerticalBindings(),
          ServiceBindings(),
          DepartmentBindings(),
          DesignationBindings(),
          CountriesBindings(),
          StatesBindings(),
          DistrictsBindings(),
          BranchBindings(),
          EmployeeBindings(),
          EmployeeDropdownBindings(),
          ReasonsBindings(),
          TasksBinding(),
          JobsBindings(),
        ],
        settings: settings,
      );

    case AppRoutes.onGoingJobs:
      return GetPageRoute<dynamic>(
        bindings: jobsBindings,
        page: () => const AppWrapper(child: OngoingJobs()),
        routeName: AppRoutes.onGoingJobs,
        settings: settings,
        title: 'Ongoing Jobs',
      );

    case AppRoutes.documentsOfAccount:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.documentsOfAccount,
        title: 'Documents',
        page: () => const AppWrapper(child: DocumentsOfAccountPage()),
        bindings: [
          DashboardBindings(),
          DocumentBindings(),
        ],
        settings: settings,
      );
    case AppRoutes.profile:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.profile,
        title: 'Profile',
        page: () => const AppWrapper(child: ProfilePage()),
        bindings: [
          UsersBindings(),
          ProfileBindings(),
        ],
        settings: const RouteSettings(
          name: AppRoutes.profile,
        ),
      );
    case AppRoutes.branches:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.branches,
        title: 'Branches',
        page: () => const AppWrapper(child: BranchesPage()),
        bindings: [
          EmployeeBindings(),
          EmployeeDropdownBindings(),
          BranchBindings(),
          CountriesBindings(),
          DistrictsBindings(),
          StatesBindings(),
        ],
        settings: settings,
      );
    case AppRoutes.branch:
      Get.routing.args = settings.arguments;
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.branch,
        title: 'Branch',
        page: () => const AppWrapper(child: BranchPage()),
        bindings: [
          EmployeeBindings(),
          EmployeeDropdownBindings(),
          CountriesBindings(),
          StatesBindings(),
          DistrictsBindings(),
          BranchBindings(),
        ],
        settings: settings,
      );
    case AppRoutes.employees:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.employees,
        title: 'Employees',
        page: () => const AppWrapper(child: EmployeesPage()),
        bindings: [
          BranchBindings(),
          CountriesBindings(),
          DistrictsBindings(),
          StatesBindings(),
          DesignationBindings(),
          DepartmentBindings(),
          EmployeeBindings(),
          EmployeeDropdownBindings(),
        ],
        settings: settings,
      );
    case AppRoutes.newEmployee:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.newEmployee,
        title: 'New Employees',
        page: () => const AppWrapper(child: CreateEmployeePage()),
        bindings: [
          BranchBindings(),
          CountriesBindings(),
          DistrictsBindings(),
          StatesBindings(),
          DesignationBindings(),
          DepartmentBindings(),
          EmployeeBindings(),
          EmployeeDropdownBindings(),
        ],
        settings: settings,
      );
    case AppRoutes.employee:
      Get.routing.args = settings.arguments;
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.employee,
        title: 'Employee',
        bindings: [
          BranchBindings(),
          CountriesBindings(),
          DistrictsBindings(),
          StatesBindings(),
          DesignationBindings(),
          DepartmentBindings(),
          EmployeeBindings(),
          EmployeeDropdownBindings(),
        ],
        page: () => const AppWrapper(child: EmployeeDetailPage()),
        settings: settings,
      );

    case AppRoutes.designations:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.designations,
        title: 'Designations',
        page: () => const AppWrapper(child: DesignationsPage()),
        binding: DesignationBindings(),
        settings: settings,
      );
    case AppRoutes.departments:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.departments,
        title: 'Departments',
        page: () => const AppWrapper(child: DepartmentsPage()),
        binding: DepartmentBindings(),
        settings: settings,
      );
    case AppRoutes.countries:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.countries,
        title: 'Countries',
        page: () => const AppWrapper(child: CountriesPage()),
        binding: CountriesBindings(),
        settings: settings,
      );
    case AppRoutes.states:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.states,
        title: 'States',
        page: () => const AppWrapper(child: StatesPage()),
        bindings: [
          CountriesBindings(),
          StatesBindings(),
        ],
        settings: settings,
      );
    case AppRoutes.districts:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.districts,
        title: 'Districts',
        page: () => const AppWrapper(child: DistrictsPage()),
        bindings: [
          CountriesBindings(),
          StatesBindings(),
          DistrictsBindings(),
        ],
        settings: settings,
      );
    case AppRoutes.accounts:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.accounts,
        title: 'Accounts',
        page: () => const AppWrapper(child: AccountsPage()),
        bindings: [
          DocumentBindings(),
          CountriesBindings(),
          StatesBindings(),
          DistrictsBindings(),
          IndustryBindings(),
          DepartmentBindings(),
          DesignationBindings(),
          BranchBindings(),
          EmployeeBindings(),
          EmployeeDropdownBindings(),
          ClientBindings(),
          ReasonsBindings(),
          AgentBindings(),
          SubIndustryBindings(),
          AccountsBindings(),
        ],
        settings: settings,
      );
    case AppRoutes.createAccount:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.createAccount,
        title: 'Create Accounts',
        page: () => const AppWrapper(child: CreateAccountPage()),
        bindings: [
          CountriesBindings(),
          StatesBindings(),
          DistrictsBindings(),
          IndustryBindings(),
          DepartmentBindings(),
          DesignationBindings(),
          BranchBindings(),
          EmployeeBindings(),
          EmployeeDropdownBindings(),
          ClientBindings(),
          ReasonsBindings(),
          AgentBindings(),
          SubIndustryBindings(),
          AccountsBindings(),
        ],
        settings: settings,
      );
    case AppRoutes.enquiries:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.enquiries,
        title: 'Enquiries',
        page: () => const AppWrapper(child: EnquiriesPage()),
        bindings: [
          CountriesBindings(),
          StatesBindings(),
          DistrictsBindings(),
          IndustryBindings(),
          ClientBindings(),
          AgentBindings(),
          EmployeeBindings(),
          EmployeeDropdownBindings(),
          AccountsBindings(),
          VerticalBindings(),
          ServiceBindings(),
          DepartmentBindings(),
          DesignationBindings(),
          BranchBindings(),
          ReasonsBindings(),
          EnquiryBindings(),
        ],
        settings: settings,
      );
    case AppRoutes.newEnquiry:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.newEnquiry,
        title: 'New Enquiries',
        page: () => const AppWrapper(child: CreateEnquiryPage()),
        bindings: [
          CountriesBindings(),
          StatesBindings(),
          DistrictsBindings(),
          IndustryBindings(),
          ClientBindings(),
          AgentBindings(),
          EmployeeBindings(),
          EmployeeDropdownBindings(),
          AccountsBindings(),
          VerticalBindings(),
          ServiceBindings(),
          DepartmentBindings(),
          DesignationBindings(),
          BranchBindings(),
          ReasonsBindings(),
          EnquiryBindings(),
        ],
        settings: settings,
      );
    case AppRoutes.clients:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.clients,
        title: 'Clients',
        page: () => const AppWrapper(child: ClientsPage()),
        bindings: [
          FilterBindings(),
          AccountsBindings(),
          CountriesBindings(),
          StatesBindings(),
          DistrictsBindings(),
          IndustryBindings(),
          DepartmentBindings(),
          DesignationBindings(),
          BranchBindings(),
          EmployeeBindings(),
          EmployeeDropdownBindings(),
          AgentBindings(),
          ClientBindings()
        ],
        settings: settings,
      );
    case AppRoutes.client:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.clients,
        title: 'Client',
        page: () => const AppWrapper(child: ClientDetailPage()),
        bindings: [
          CountriesBindings(),
          StatesBindings(),
          DistrictsBindings(),
          IndustryBindings(),
          DepartmentBindings(),
          DesignationBindings(),
          BranchBindings(),
          AgentBindings(),
          ClientBindings()
        ],
        settings: settings,
      );

    case AppRoutes.createClientBasics:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.createClientBasics,
        title: 'Create Client',
        page: () => const AppWrapper(child: CreateClientWithBasicDetailsPage()),
        bindings: [
          CountriesBindings(),
          StatesBindings(),
          DistrictsBindings(),
          IndustryBindings(),
          EmployeeBindings(),
          EmployeeDropdownBindings(),
          AgentBindings(),
          ClientBindings()
        ],
        settings: settings,
      );

    case AppRoutes.createUser:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.createUser,
        title: 'Create Client',
        page: () => const AppWrapper(child: CreateUserPage()),
        bindings: [
          CountriesBindings(),
          StatesBindings(),
          DistrictsBindings(),
          IndustryBindings(),
          EmployeeBindings(),
          EmployeeDropdownBindings(),
          UsersBindings(),
        ],
        settings: settings,
      );

    case AppRoutes.notifications:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.notifications,
        title: 'Notifications',
        page: () => const AppWrapper(child: NotificationPage()),
        bindings: [
          NotificationBinding(),
        ],
        settings: settings,
      );
    case AppRoutes.industries:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.industries,
        title: 'Industries',
        page: () => const AppWrapper(child: IndustriesPage()),
        binding: IndustryBindings(),
        settings: settings,
      );
    case AppRoutes.services:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.services,
        title: 'Services',
        page: () => const AppWrapper(child: ServicesPage()),
        bindings: [
          EmployeeBindings(),
          EmployeeDropdownBindings(),
          ServiceBindings(),
          VerticalBindings(),
        ],
        settings: settings,
      );
    case AppRoutes.newService:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.newService,
        title: 'New Services',
        page: () => const AppWrapper(child: CreateServicePage()),
        bindings: [
          EmployeeBindings(),
          EmployeeDropdownBindings(),
          ServiceBindings(),
          VerticalBindings(),
        ],
        settings: settings,
      );
    case AppRoutes.verticals:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.verticals,
        title: 'Verticals',
        page: () => const AppWrapper(child: VerticalsPage()),
        binding: VerticalBindings(),
        settings: settings,
      );
    case AppRoutes.agents:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.agents,
        title: 'Agents',
        page: () => const AppWrapper(child: AgentsPage()),
        bindings: [
          CountriesBindings(),
          StatesBindings(),
          DistrictsBindings(),
          BranchBindings(),
          DepartmentBindings(),
          DesignationBindings(),
          EmployeeBindings(),
          EmployeeDropdownBindings(),
          FilterBindings(),
          AgentBindings(),
        ],
        settings: settings,
      );

    case AppRoutes.agentDetail:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.agentDetail,
        title: 'AgentDetail',
        page: () => const AppWrapper(
          child: AgentDetailPage(),
        ),
        settings: settings,
      );
    case AppRoutes.vendors:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.vendors,
        title: 'Vendors',
        page: () => const AppWrapper(
          child: VendorsPage(),
        ),
        bindings: [
          EmployeeBindings(),
          EmployeeDropdownBindings(),
          FilterBindings(),
          VendorTypeBindings(),
          VendorsBindings(),
        ],
        settings: settings,
      );

    case AppRoutes.vendorsDetail:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.vendorsDetail,
        title: 'Vendors Detail',
        page: () => const AppWrapper(
          child: VendorDetailPage(),
        ),
        bindings: [
          VendorsBindings(),
        ],
        settings: settings,
      );
    case AppRoutes.vendorsType:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.vendorsType,
        title: 'Vendors Type',
        page: () => const AppWrapper(
          child: VendorTypesPage(),
        ),
        bindings: [VendorTypeBindings()],
        settings: settings,
      );
    case AppRoutes.passwordSites:
      return GetPageRoute<dynamic>(
        routeName: AppRoutes.passwordSites,
        title: 'Password Sites',
        page: () => const AppWrapper(
          child: PasswordSitesPage(),
        ),
        bindings: [PasswordSitesBindings()],
        settings: settings,
      );

    default:
      return null;
  }
}
