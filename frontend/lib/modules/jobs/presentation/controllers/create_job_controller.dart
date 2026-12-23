import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/domain/usecases/auth/auth_usecase.dart';
import 'package:taxzilla_app/modules/client/presentation/pages/clients/widget/create_client_page.dart';
import 'package:taxzilla_app/modules/configs/domain/entities/job_status.dart';
import 'package:taxzilla_app/modules/configs/presentation/controllers/configs_controller.dart';
import 'package:taxzilla_app/modules/enquiry/domain/resources/create_enquiry_type.dart';
import 'package:taxzilla_app/modules/external/presentation/pages/agents/widget/create_agent_page.dart';
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';
import 'package:taxzilla_app/modules/jobs/domain/usecases/jobs_usecase.dart';
import 'package:taxzilla_app/modules/services/domain/entities/service.dart';
import 'package:taxzilla_app/modules/services/domain/entities/vertical.dart';
import 'package:taxzilla_app/modules/services/domain/resources/repeat_type.dart';
import 'package:taxzilla_app/modules/tasks/domain/resources/enum/task_document_status.dart';
import 'package:taxzilla_app/modules/tasks/domain/resources/enum/task_payment_status.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_const.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_routes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class CreateJobController extends GetxController {
  final JobsUsecase _jobsUsecase;
  final DashboardController _dashboardController;
  final ConfigsController _configsController;
  final AuthUsecase _authUsecase;
  final EventService _eventService;

  Rx<TextFieldState> clientState = TextFieldState().obs;
  Rx<TextFieldState> verticalState = TextFieldState().obs;
  Rx<TextFieldState> serviceState = TextFieldState().obs;
  Rx<TextFieldState> serviceForState = TextFieldState().obs;
  Rx<TextFieldState> serviceRemarkState = TextFieldState().obs;
  Rx<TextFieldState> periodRemarkState = TextFieldState().obs;

  Rx<FilterUserData>? selectedClient;
  Rx<Service>? selectedService;
  Rx<Vertical>? selectedVertical;

  Rx<DateTime>? dueAt;
  Rx<TextFieldState> dueAtState = TextFieldState().obs;

  RxBool isCreatingJob = false.obs;

  Rx<TextFieldState> agentState = TextFieldState().obs;
  Rx<FilterUserData>? selectedAgent;

  Rx<CreateEnquiryType> createType = CreateEnquiryType.direct.obs;

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  PopoverController popoverController = PopoverController();

  RxBool isInitializing = false.obs;

  RxBool isOldJob = false.obs;

  Rx<TextFieldState> jobIdState = TextFieldState().obs;
  Rx<DateTime>? oldJobDate;
  Rx<TextFieldState> oldJobDateState = TextFieldState().obs;
  RxBool canRecur = false.obs;
  Rx<TextFieldState> jobStatusState = TextFieldState().obs;
  Rx<JobStatus>? selectedJobStatus;
  Rx<TextFieldState> documentStatusState = TextFieldState().obs;
  Rx<TaskDocumentStatus>? selectedDocumentStatus;
  Rx<TextFieldState> paymentStatusState = TextFieldState().obs;
  Rx<TaskPaymentStatus>? selectedPaymentStatus;

  List<JobStatus> get jobStatusList =>
      _configsController.configs?.value.tasksStatus
          ?.where((e) => e.isActive == true)
          .toList() ??
      [];

  Rx<bool> haveMigrationPermission = false.obs;

  CreateJobController(
    this._dashboardController,
    this._jobsUsecase,
    this._eventService,
    this._configsController,
    this._authUsecase,
  );

  @override
  void onInit() {
    super.onInit();

    _eventService.listenEvent(AppEvents.jobClosed, () {
      clear();
    });

    checkMigrationPermission();
  }

  void checkMigrationPermission() async {
    final response = await _authUsecase.getUserId();

    String? userId = response.data;
    if (userId == null) return;

    haveMigrationPermission.value = _dashboardController
            .employeePermissions?.value.organization?.migration?.access ??
        false;
  }

  bool get _isCreateJobValid {
    if (isCreatingJob.value) return false;

    if (isOldJob.value) {
      if (oldJobDate == null) {
        oldJobDateState.error('Job date cannot be empty');
        return false;
      }
      oldJobDateState.clearError();

      if (oldJobDate!.value.isBefore(
              getFinancialYearStartDate(DateTime.now()).subtract(1.days)) &&
          jobIdState.text.isEmpty) {
        jobIdState.error(TrConstants.jobIdCannotBeEmpty.tr);
        return false;
      }
      jobIdState.clearError();

      if (selectedJobStatus == null) {
        jobStatusState.error(TrConstants.jobStatusError.tr);
        return false;
      }
      jobStatusState.clearError();
    }

    if (createType.value == CreateEnquiryType.agent) {
      if (selectedAgent == null) {
        agentState.error('Client Agent cannot be empty');
        return false;
      }
      agentState.clearError();
    }

    if (selectedClient == null) {
      clientState.error('Client cannot be empty');
      return false;
    }
    clientState.clearError();

    if (selectedVertical == null) {
      verticalState.error('Vertical cannot be empty');
      return false;
    }
    verticalState.clearError();

    if (selectedService == null) {
      serviceState.error('Service cannot be empty');
      return false;
    }
    serviceState.clearError();

    return true;
  }

  void createJob() async {
    if (!_isCreateJobValid) return;

    isCreatingJob.value = true;

    final DataResponse response = await _jobsUsecase.createJob(
      verticalId: selectedVertical!.value.id,
      serviceId: selectedService!.value.id,
      accountId: selectedClient!.value.id,
      serviceFor: serviceForState.text.trim().isEmpty
          ? null
          : serviceForState.text.trim(),
      serviceRemark: serviceRemarkState.text.trim().isEmpty
          ? null
          : serviceRemarkState.text.trim(),
      periodRemark: periodRemarkState.text.trim().isEmpty
          ? null
          : periodRemarkState.text.trim(),
      startAt: isOldJob.value ? oldJobDate?.value : null,
      jobId: isOldJob.value ? jobIdState.text : null,
      canRecur: isOldJob.value ? canRecur.value : null,
      status: isOldJob.value ? selectedJobStatus?.value.name : null,
      paymentStatus: isOldJob.value ? selectedPaymentStatus?.value.id : null,
      documentStatus: isOldJob.value ? selectedDocumentStatus?.value.id : null,
      dueAt: dueAt?.value,
    );

    if (response.status.isNotSuccess) {
      isCreatingJob.value = false;

      return Get.context?.showError(response.message);
    }

    Get.context?.showSuccess(response.message);
    _eventService.addEvent(AppEvents.jobCreated);
    clear();
  }

  void onChangedIsOldJob(bool value) {
    isOldJob.value = value;
  }

  void setVertical(Vertical vertical) {
    verticalState.value.controller.text = vertical.name ?? '';

    isInitializing.value = true;
    if (selectedVertical != null) {
      selectedVertical!.value = vertical;
      isInitializing.value = false;
      return;
    }

    selectedVertical = vertical.obs;
    isInitializing.value = false;
  }

  void setClient(FilterUserData account) {
    clientState.value.controller.text = account.name;

    isInitializing.value = true;
    if (selectedClient != null) {
      selectedClient!.value = account;
      isInitializing.value = false;
      return;
    }

    selectedClient = account.obs;
    isInitializing.value = false;
  }

  void onServiceChange(Service? service) {
    if (service == null) return;

    isInitializing.value = true;
    serviceState.value.controller.text = service.name ?? '';

    if (selectedService != null) {
      selectedService!.value = service;
      isInitializing.value = false;
      return;
    }

    selectedService = service.obs;
    isInitializing.value = false;
  }

  void clearService() async {
    selectedService = null;
    serviceState.clear();
  }

  void onVerticalChange(Vertical? vertical) {
    if (vertical == null) return;

    setVertical(vertical);
    _eventService.addEventWithData(
        AppEvents.getServicesOfVertical, {'vertical': vertical.id});
    selectedService = null;
    serviceState.clear();
  }

  void onSelectAgent(FilterUserData? agent) async {
    if (agent == null) return;

    setAgent(agent);
    _eventService
        .addEventWithData(AppEvents.getAccountsOfAgent, {'agentId': agent.id});
  }

  void setAgent(FilterUserData agent) {
    selectedClient = null;
    clientState.clear();

    if (selectedAgent == null) {
      selectedAgent = agent.obs;
      return;
    }

    selectedAgent!.value = agent;
  }

  void onSelectCreateType(Set<CreateEnquiryType> value) {
    createType.value = value.first;
    clear();
    _eventService.addEventWithData(AppEvents.getAccountsOfAgent, {});
  }

  void onAddAgent() {
    if (Get.context?.isMobile ?? false) {
      Get.toNamed(AppRoutes.createAgent,
              id: _dashboardController.id, arguments: agentState.text)
          ?.whenComplete(() {
        _eventService.addEventWithData(
            AppEvents.refreshAgentDropdown, agentState.text);
      });
      return;
    }

    Get.dialog(const CreateAgentDialog(), arguments: agentState.text)
        .whenComplete(() {
      _eventService.addEventWithData(
          AppEvents.refreshAgentDropdown, agentState.text);
    });
  }

  void onAddClient() {
    if (Get.context?.isMobile ?? false) {
      Get.toNamed(AppRoutes.createClientBasics,
              id: _dashboardController.id, arguments: clientState.text)
          ?.whenComplete(() => whenCompleteAddClient());
      return;
    }

    Get.dialog(
            CreateClientWithBasicDetailsDialog(agent: selectedAgent?.value.id),
            arguments: clientState.text)
        .whenComplete(() => whenCompleteAddClient());
  }

  void whenCompleteAddClient() {
    _eventService.addEventWithData(AppEvents.getAccountsOfAgent, {
      'name': clientState.text,
      'agentId': createType.value == CreateEnquiryType.agent
          ? selectedAgent?.value.id
          : null
    });
  }

  void onAddService() {
    Get.toNamed(AppRoutes.newService, id: _dashboardController.id, arguments: {
      'name': serviceState.text,
      'vertical': selectedVertical?.value
    })?.whenComplete(() {
      _eventService.addEventWithData(AppEvents.getServicesOfVertical,
          {'name': serviceState.text, 'vertical': selectedVertical?.value.id});
    });
    return;
  }

  void onClientChange(FilterUserData? client) {
    if (client == null) return;

    setClient(client);
  }

  void selectDueAt() async {
    if (selectedService!.value.repeatType!.toRepeatType != RepeatType.once) {
      final date = await selectDate(dueAt?.value, 'Due At',
          firstDate: AppConstants.firstDate);
      if (date == null) return;
      setDueAt(date);
    }
  }

  void setDueAt(DateTime? date) {
    if (date == null) return;

    isInitializing.value = true;
    dueAtState.value.controller.text = date.toDDMMMYYYYWithSpace;

    if (dueAt == null) {
      dueAt = date.obs;
      isInitializing.value = false;
      return;
    }

    dueAt!.value = date;
    isInitializing.value = false;
  }

  Future<DateTime?> selectDate(
    DateTime? initialDate,
    String title, {
    DateTime? firstDate,
    DateTime? lastDate,
  }) async {
    if (Get.context == null) return null;

    return await showDatePicker(
      context: Get.context!,
      lastDate: lastDate ?? AppConstants.lastDate,
      firstDate: firstDate ?? DateTime.now(),
      helpText: title,
      initialDate: initialDate ?? DateTime.now(),
    );
  }

  void clear() {
    clientState.clear();
    serviceState.clear();
    verticalState.clear();
    serviceForState.clear();
    serviceRemarkState.clear();
    periodRemarkState.clear();
    dueAtState.clear();

    selectedClient = null;
    selectedService = null;
    selectedVertical = null;
    dueAt = null;

    isCreatingJob.value = false;

    agentState.clear();
    selectedAgent = null;

    isInitializing.value = false;

    isOldJob.value = false;

    jobIdState.clear();
    oldJobDate = null;
    oldJobDateState.clear();
    canRecur.value = false;
    jobStatusState.clear();
    selectedJobStatus = null;
    documentStatusState.clear();
    selectedDocumentStatus = null;
    paymentStatusState.clear();
    selectedPaymentStatus = null;
  }

  void clearAgent() async {
    selectedAgent = null;
    agentState.clear();
  }

  void clearVertical() async {
    selectedVertical = null;
    verticalState.clear();
  }

  void clearClient() async {
    selectedClient = null;
    clientState.clear();
  }

  void onChangedCanRecur(bool val) {
    canRecur.value = val;
  }

  void onChangeJobStatus(String? val) {
    final status = jobStatusList.firstWhereOrNull((e) => e.name == val);
    if (status == null) return;

    if (selectedJobStatus == null) {
      selectedJobStatus = status.obs;
      return;
    }

    selectedJobStatus!.value = status;
  }

  void onSelectDocumentStatus(String? id) {
    final status = id.toTaskDocumentStatus;

    if (status == null) return;

    if (selectedDocumentStatus == null) {
      selectedDocumentStatus = status.obs;
      return;
    }

    selectedDocumentStatus!.value = status;
  }

  void onSelectPaymentStatus(String? id) {
    final status = id.toTaskPaymentStatus;

    if (status == null) return;

    if (selectedPaymentStatus == null) {
      selectedPaymentStatus = status.obs;
      return;
    }

    selectedPaymentStatus!.value = status;
  }

  void onSelectOldJobDate() async {
    final date = await selectDate(
      oldJobDate?.value,
      'Old Job Date',
      firstDate: AppConstants.firstDate,
      lastDate: DateTime.now(),
    );
    if (date == null) return;

    setOldJobDate(date);
  }

  DateTime getFinancialYearStartDate(DateTime now) {
    final year = now.year;
    return DateTime(year, 4, 1);
  }

  void setOldJobDate(DateTime? selectedDate) {
    if (selectedDate == null) return;

    oldJobDateState.value.controller.text = selectedDate.toDDMMMYYYYWithSpace;

    if (oldJobDate == null) {
      oldJobDate = selectedDate.obs;
      return;
    }

    oldJobDate!.value = selectedDate;
  }
}
