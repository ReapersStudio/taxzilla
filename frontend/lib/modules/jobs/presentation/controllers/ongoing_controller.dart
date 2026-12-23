/*
 * Copyright (c) 2025.
 */

import 'dart:developer' hide Service;

import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:taxzilla_app/modules/auth/domain/usecases/auth/auth_usecase.dart';
import 'package:taxzilla_app/modules/configs/domain/entities/job_status.dart';
import 'package:taxzilla_app/modules/configs/presentation/controllers/configs_controller.dart';
import 'package:taxzilla_app/modules/enquiry/domain/resources/agent_filter_type.dart';
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';
import 'package:taxzilla_app/modules/jobs/data/data_sources/jobs_service.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/job.dart';
import 'package:taxzilla_app/modules/jobs/presentation/pages/ongoing/widget/status/job_status_dialog.dart';
import 'package:taxzilla_app/modules/options/domain/entities/reason.dart';
import 'package:taxzilla_app/modules/services/domain/entities/service.dart';
import 'package:taxzilla_app/modules/services/domain/entities/vertical.dart';
import 'package:taxzilla_app/modules/tasks/domain/resources/enum/job_header_type.dart';
import 'package:taxzilla_app/modules/tasks/domain/resources/enum/job_sort_by_types.dart';
import 'package:taxzilla_app/modules/tasks/domain/resources/enum/task_document_status.dart';
import 'package:taxzilla_app/modules/tasks/domain/resources/enum/task_payment_status.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/paginated_response.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_const.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_routes.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/enum/rows_per_page.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/extension_for_table.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';
import 'package:taxzilla_app/shared/presentation/widgets/card/date_range_picker_card.dart';

List<JobHeaderType> ongoingJobHeaders = [
  JobHeaderType.agent,
  JobHeaderType.assignedTo,
  JobHeaderType.client,
  JobHeaderType.createdAt,
  JobHeaderType.cro,
  JobHeaderType.dueDate,
  JobHeaderType.documentStatus,
  JobHeaderType.jobNo,
  JobHeaderType.paymentStatus,
  JobHeaderType.pro,
  JobHeaderType.service,
  JobHeaderType.status,
  JobHeaderType.vertical,
  JobHeaderType.cancelInfo,
];

class OngoingController extends GetxController {
  final AuthUsecase _authUsecase;
  final DashboardController _dashboardController;
  final ConfigsController _configsController;
  final EventService _eventService;

  RxList<Job> jobs = <Job>[].obs;
  RxBool isFetchingJobs = false.obs;

  RxBool isPermissionDenied = false.obs;

  RxBool showAsList = true.obs;

  Rx<TextFieldState> nameState = TextFieldState().obs;
  RxBool isCreating = false.obs;

  GlobalKey<ScaffoldState> taskScaffoldKey = GlobalKey<ScaffoldState>();

  List<JobStatus> get jobStatusList =>
      _configsController.configs?.value.tasksStatus
          ?.where((e) => e.isActive == true)
          .toList() ??
      [];

  RxBool canFetchJobs = false.obs;

  JobsService? _jobsService;

  RxBool isUpdatingJob = false.obs;

  RxInt limit = 10.obs;
  RxInt page = 1.obs;
  RxInt total = 0.obs;
  RxInt totalPage = 1.obs;

  final Rx<TextFieldState> rowsPerPageState = TextFieldState().obs;

  String get currentPage => (page.value, total.value, limit.value).getRange;

  bool get canGoToPreviousPage => page > 1;

  bool get canGoToNextPage => page < totalPage.value;

  /// Cancel Job
  Rx<TextFieldState> cancelJobReasonState = TextFieldState().obs;
  Rx<TextFieldState> cancelJobReasonDropdownState = TextFieldState().obs;
  Rx<Reason>? selectedCancelJobReason;
  RxBool isCancelingJob = false.obs;

  /// Filter
  ///
  PopoverController popoverController = PopoverController();
  Rx<TextFieldState> sortByTypeState = TextFieldState().obs;
  Rx<JobSortByType> selectedSortByType = JobSortByType.job.obs;
  RxBool isAscending = true.obs;

  RxBool isAccountsExpanded = false.obs;
  RxBool isCreatedByExpanded = false.obs;
  RxBool isAssignedToExpanded = false.obs;
  RxBool isServicesExpanded = false.obs;

  String get sortOrderType => isAscending.value ? 'asc' : 'desc';

  Rx<TextFieldState> jobIdState = TextFieldState().obs;

  Rx<TextFieldState> clientState = TextFieldState().obs;
  RxList<FilterUserData> clientsFilteredData = <FilterUserData>[].obs;

  Rx<TextFieldState> agentState = TextFieldState().obs;
  RxList<FilterUserData> agentsFilteredData = <FilterUserData>[].obs;
  Rx<AgentFilterType>? agentFilterType;
  Rx<TextFieldState> agentFilterTypeState = TextFieldState().obs;

  Rx<TextFieldState> serviceFilterState = TextFieldState().obs;
  RxList<Service> serviceFilteredData = <Service>[].obs;

  Rx<TextFieldState> verticalFilterState = TextFieldState().obs;
  RxList<Vertical> verticalFilteredData = <Vertical>[].obs;

  Rx<TextFieldState> assignedToState = TextFieldState().obs;
  RxList<FilterUserData> assignedToFilteredData = <FilterUserData>[].obs;

  Rx<TextFieldState> createdByState = TextFieldState().obs;
  RxList<FilterUserData> createdByFilteredData = <FilterUserData>[].obs;

  Rx<TextFieldState> croState = TextFieldState().obs;
  RxList<FilterUserData> croFilteredData = <FilterUserData>[].obs;

  Rx<TextFieldState> jobStatusState = TextFieldState().obs;
  RxList<JobStatus> jobStatusFilteredData = <JobStatus>[].obs;

  Rx<TextFieldState> paymentStatusState = TextFieldState().obs;
  RxList<TaskPaymentStatus> paymentStatusFilteredData =
      <TaskPaymentStatus>[].obs;

  Rx<TextFieldState> documentStatusState = TextFieldState().obs;
  RxList<TaskDocumentStatus> documentStatusFilteredData =
      <TaskDocumentStatus>[].obs;

  Rx<TextFieldState> dueDateState = TextFieldState().obs;
  Rx<DateTime>? dueStartDate;
  Rx<DateTime>? dueEndDate;

  Rx<JobHeaderType>? hoveredHeader;

  RxBool isInitializing = false.obs;

  bool get isFilter =>
      clientsFilteredData.isNotEmpty ||
      assignedToFilteredData.isNotEmpty ||
      createdByFilteredData.isNotEmpty ||
      croFilteredData.isNotEmpty ||
      serviceFilteredData.isNotEmpty ||
      jobIdState.text.isNotEmpty ||
      verticalFilteredData.isNotEmpty ||
      dueStartDate != null ||
      dueEndDate != null ||
      agentFilterType != null ||
      agentsFilteredData.isNotEmpty ||
      jobStatusFilteredData.isNotEmpty ||
      paymentStatusFilteredData.isNotEmpty ||
      documentStatusFilteredData.isNotEmpty ||
      selectedSortByType.value != JobSortByType.job ||
      !isAscending.value;

  final Map<String, PopoverController> controllers = {
    JobHeaderType.jobNo.id: PopoverController(),
    JobHeaderType.dueDate.id: PopoverController(),
    JobHeaderType.createdAt.id: PopoverController(),
    JobHeaderType.agent.id: PopoverController(),
    JobHeaderType.client.id: PopoverController(),
    JobHeaderType.vertical.id: PopoverController(),
    JobHeaderType.service.id: PopoverController(),
    JobHeaderType.cro.id: PopoverController(),
    JobHeaderType.pro.id: PopoverController(),
    JobHeaderType.cancelInfo.id: PopoverController(),
    JobHeaderType.status.id: PopoverController(),
    JobHeaderType.paymentStatus.id: PopoverController(),
    JobHeaderType.documentStatus.id: PopoverController(),
    JobHeaderType.canRecur.id: PopoverController(),
    JobHeaderType.nextOccurrence.id: PopoverController(),
    JobHeaderType.nextOccurrenceDueAt.id: PopoverController(),
    JobHeaderType.isCancelled.id: PopoverController(),
  };

  final Map<String, double> columnWidths = {
    JobHeaderType.jobNo.id: 160,
    JobHeaderType.dueDate.id: 160,
    JobHeaderType.createdAt.id: 160,
    JobHeaderType.agent.id: 160,
    JobHeaderType.client.id: 180,
    JobHeaderType.vertical.id: 160,
    JobHeaderType.service.id: 220,
    JobHeaderType.cro.id: 160,
    JobHeaderType.pro.id: 160,
    JobHeaderType.status.id: 180,
    JobHeaderType.paymentStatus.id: 160,
    JobHeaderType.documentStatus.id: 160,
    JobHeaderType.cancelInfo.id: 200,
    JobHeaderType.isCancelled.id: 160,
    JobHeaderType.canRecur.id: 160,
  };
  RxBool isUpdatingColumnWidth = false.obs;

  OngoingController(
    this._authUsecase,
    this._dashboardController,
    this._configsController,
    this._eventService,
  );

  @override
  void onInit() {
    super.onInit();
    _eventService.listenEvent(AppEvents.jobCreated, () {
      closeEndDrawer();
      getJobs();
    });

    _eventService.listenEvent(AppEvents.taskUpdated, () {
      getJobs();
    });

    setSocket();
  }

  @override
  void onClose() {
    super.onClose();
    _jobsService?.disconnect();
  }

  bool onColumnResizeUpdate(ColumnResizeUpdateDetails details) {
    if (details.width < AppSizes.tableColumnMinWidth) return false;

    isUpdatingColumnWidth.value = true;
    columnWidths[details.column.columnName] = details.width;

    isUpdatingColumnWidth.value = false;

    return true;
  }

  void setSocket() async {
    DataResponse<String> response = await _authUsecase.getToken();
    if (response.data == null) return;

    String token = response.data!;

    _jobsService = JobsService(token);

    initSocket();
  }

  void initSocket() {
    try {
      isFetchingJobs.value = true;

      _jobsService?.connect();

      _jobsService?.listenToEvent('connection', (data) {
        log('Tag: on connection $data');
        canFetchJobs.value = data as bool? ?? false;

        if (canFetchJobs.value) getJobs();
      });

      _jobsService?.listenToEvent('exception', onHandleException);

      _jobsService?.listenToEvent('jobs', onHandleJobs);

      _jobsService?.listenToEvent('job', (data) {
        log('Tag: on listen Single task $data');
        addToJobs(data);
      });

      _jobsService?.listenToEvent('job.updated', (data) {
        log('Tag: Job Updated $data');
        addToJobs(data);
      });

      _jobsService?.listenToEvent('job.status.updated', (data) {
        log('Tag: Job Status Updated $data');
        addToJobs(data);
      });

      _jobsService?.listenToEvent('job.document.approved', (data) {
        log('Tag: Job Document Approved $data');
        addToJobs(data);
      });

      _jobsService?.listenToEvent('job.document.rejected', (data) {
        log('Tag: Job Document Rejected $data');
        addToJobs(data);
      });

      _jobsService?.listenToEvent('job.document.uploaded', (data) {
        log('Tag: Job Document Uploaded $data');
        addToJobs(data);
      });
    } catch (e) {
      log('Tag: init socket error ${e.toString()}');
      Get.context?.showError(e.toString());
    }
  }

  void getJobs() {
    isFetchingJobs.value = true;

    _jobsService?.getJobs(
      limit: limit.value,
      page: page.value,
      sortBy: selectedSortByType.value.id,
      sortOrder: sortOrderType,
      dueAtAfter: dueStartDate?.value,
      dueAtBefore:
          dueEndDate == null ? null : getDateToLastMoment(dueEndDate!.value),
      jobId: jobIdState.text.isEmpty ? null : jobIdState.text,
      agent: agentFilterType?.value == AgentFilterType.direct
          ? null
          : agentsFilteredData.map((e) => e.id).toList(),
      managedBy: agentFilterType?.value.id,
      assignedTo: assignedToFilteredData.map((e) => e.id).toList(),
      createdBy: createdByFilteredData.map((e) => e.id).toList(),
      service: serviceFilteredData.map((e) => e.id).toList(),
      vertical: verticalFilteredData.map((e) => e.id).toList(),
      account: clientsFilteredData.map((e) => e.id).toList(),
      cro: croFilteredData.map((e) => e.id).toList(),
      status: jobStatusFilteredData.map((e) => e.name).toList(),
      documentStatus: documentStatusFilteredData.map((e) => e.id).toList(),
      paymentStatus: paymentStatusFilteredData.map((e) => e.id).toList(),
    );
  }

  void handleError(e) {
    log('Tag: handle error ${e.toString()}');
    isFetchingJobs.value = false;
    Get.context?.showError(e.toString());
  }

  void onHandleException(e) {
    log('Tag: handle exception ${e.toString()}');
    isFetchingJobs.value = false;
    Get.context?.showError(e.toString());
  }

  void onHandleJobs(value) {
    log('Tag: Jobs: $value');
    final response = PaginatedResponse<Job>.fromJson(
        value, (e) => Job.fromJson(e as Map<String, dynamic>));

    totalPage.value = getPages(response.total);
    total.value = response.total ?? 0;

    jobs.value = response.items ?? [];

    isFetchingJobs.value = false;
  }

  void addToJobs(dynamic value) {
    if (value == null) return;

    final Job job = Job.fromJson(value);

    if (jobs.any((e) => e.id == job.id)) {
      int index = jobs.indexWhere((e) => e.id == job.id);
      if (index > -1) {
        jobs.removeAt(index);
        jobs.add(job);
        jobs.sort((a, b) => isAscending.value
            ? a.createdAt?.compareTo(b.createdAt ?? DateTime.now()) ?? 0
            : b.createdAt?.compareTo(a.createdAt ?? DateTime.now()) ?? 0);
      }
      return;
    }

    jobs.add(job);
    jobs.sort((a, b) => isAscending.value
        ? a.createdAt?.compareTo(b.createdAt ?? DateTime.now()) ?? 0
        : b.createdAt?.compareTo(a.createdAt ?? DateTime.now()) ?? 0);
  }

  void openEndDrawer() {
    if (taskScaffoldKey.currentState?.isEndDrawerOpen != true) {
      taskScaffoldKey.currentState?.openEndDrawer();
    }
  }

  void closeEndDrawer() {
    if (taskScaffoldKey.currentState?.isEndDrawerOpen == true) {
      taskScaffoldKey.currentState?.closeEndDrawer();
    }
  }

  void onEndDrawerChanged(bool value) {
    if (!value) {
      _eventService.addEvent(AppEvents.jobClosed);
      _eventService.addEvent(AppEvents.getAccounts);
    }
  }

  void clear(bool isOpened) {
    if (!isOpened) nameState.clear();
  }

  void changeToList() {
    showAsList.value = true;
  }

  void changeToKanbanList() {
    showAsList.value = false;
  }

  void openJobDetails(index) {
    String id = jobs[index].id;

    Get.toNamed(
      '${AppRoutes.onGoingJobs}/$id',
      id: _dashboardController.id,
    );
  }

  int getPages(int? length) {
    return length == null ? 1 : (length / limit.value).ceilToDouble().toInt();
  }

  void changePage(int value) {
    if (page.value == value) return;

    page.value = value;
    getJobs();
  }

  void previousPage() {
    changePage(page.value - 1);
  }

  void nextPage() {
    changePage(page.value + 1);
  }

  void firstPage() {
    changePage(1);
  }

  void lastPage() {
    changePage(totalPage.value);
  }

  void changedLimit(String? value) {
    RowsPerPage? rows = value.toRowsPerPage();
    if (rows == null) return;

    limit.value = rows.value;
    page.value = 1;
    getJobs();
  }

  void onJobDocumentStatusChange(String? docStatus, String taskId) {
    _jobsService?.updateJob(taskId, documentStatus: docStatus);
  }

  void onJobPaymentStatusChange(String? paymentStatus, String taskId) {
    _jobsService?.updateJob(taskId, paymentStatus: paymentStatus);
  }

  void onJobPriorityChange(String? priority, String taskId) {
    _jobsService?.updateJob(taskId, priority: priority);
  }

  Future<void> onUpdateJobStatusAndCancelJob(
    String jobId, {
    required String reason,
    required String status,
    required bool isCancel,
  }) async {
    if (isCancel) await _jobsService?.cancelJob(jobId, reason: reason);

    await _jobsService?.updateJobStatus(jobId, status: status);
  }

  void onJobStatusChange(String? status, String jobId) {
    if (status == null) return;

    final job = jobs.firstWhereOrNull((e) => e.id == jobId);
    if (job == null) return;

    if (status == 'HISTORY') {
      if (job.cancelInfo?.isCancelled == true) {
        return Get.context?.showError('This job was Cancelled');
      }

      Get.dialog(JobStatusDialog(jobId: jobId)).whenComplete(
          () => _eventService.addEvent(AppEvents.clearJobHistory));

      return;
    }

    _jobsService?.updateJobStatus(jobId, status: status);
  }

  /// Filter
  ///

  void onSelectDueAtFilter() async {
    if (Get.context == null) return;

    DateTimeRange? range = await showDateRangePicker(
      context: Get.context!,
      firstDate: AppConstants.firstDate,
      lastDate: AppConstants.lastDate,
      currentDate: DateTime.now(),
      barrierColor: Get.theme.hoverColor,
      initialDateRange: DateTimeRange(
        start: dueStartDate?.value ?? DateTime.now(),
        end: dueEndDate?.value ?? DateTime.now(),
      ),
      confirmText: TrConstants.save.tr,
      initialEntryMode: DatePickerEntryMode.calendarOnly,
      builder: (context, child) {
        if (child == null) return const SizedBox();

        return DateRangePickerCard(child: child);
      },
    );

    if (range == null) return;
    dueDateState.value.controller.text =
        '${range.start.toDDMMMYYYY} - ${range.end.toDDMMMYYYY}';

    setDueAtStartDate(range.start);
    setDueAtEndDate(range.end);
  }

  void setDueAtStartDate(DateTime? date) {
    if (date == null) return;

    if (dueStartDate == null) {
      dueStartDate = date.obs;
      return;
    }

    dueStartDate!.value = date;
  }

  void setDueAtEndDate(DateTime? date) {
    if (date == null) return;

    if (dueEndDate == null) {
      dueEndDate = date.obs;
      return;
    }

    dueEndDate!.value = date;
  }

  void onChangeService(Service? service) {
    if (service == null) return;

    if (serviceFilteredData.any((e) => e.id == service.id)) {
      serviceFilteredData.removeWhere((e) => e.id == service.id);
    } else {
      serviceFilteredData.add(service);
    }

    serviceFilterState.clear();
  }

  void onChangeVertical(Vertical? vertical) {
    if (vertical == null) return;

    if (verticalFilteredData.any((e) => e.id == vertical.id)) {
      verticalFilteredData.removeWhere((e) => e.id == vertical.id);
    } else {
      verticalFilteredData.add(vertical);
    }

    verticalFilterState.clear();
  }

  void onChangeClient(FilterUserData? client) {
    if (client == null) return;

    if (clientsFilteredData.any((e) => e.id == client.id)) {
      clientsFilteredData.removeWhere((e) => e.id == client.id);
    } else {
      clientsFilteredData.add(client);
    }

    clientState.clear();
    isFetchingJobs.value = false;
  }

  void onChangeAgentFilterType(String? id) {
    AgentFilterType? type = id.toAgentFilterType;
    if (type == null) return;

    if (type == AgentFilterType.direct) agentsFilteredData.clear();

    isInitializing.value = true;
    agentFilterTypeState.value.controller.text = type.name;
    if (agentFilterType == null) {
      agentFilterType = type.obs;
      isInitializing.value = false;
      return;
    }

    agentFilterType!.value = type;
    isInitializing.value = false;
  }

  void onChangeAgent(FilterUserData? agent) {
    if (agent == null) return;

    if (agentsFilteredData.any((e) => e.id == agent.id)) {
      agentsFilteredData.removeWhere((e) => e.id == agent.id);
    } else {
      agentsFilteredData.add(agent);
    }

    agentState.clear();
    isFetchingJobs.value = false;
  }

  void onSelectAssignedTo(FilterUserData? data) {
    if (data == null) return;

    isInitializing.value = true;
    if (assignedToFilteredData.any((e) => e.id == data.id)) {
      assignedToFilteredData.removeWhere((e) => e.id == data.id);
    } else {
      assignedToFilteredData.add(data);
    }

    assignedToState.clear();
    isInitializing.value = false;
  }

  void onSelectCreatedBy(FilterUserData? data) {
    if (data == null) return;

    isInitializing.value = true;
    if (createdByFilteredData.any((e) => e.id == data.id)) {
      createdByFilteredData.removeWhere((e) => e.id == data.id);
    } else {
      createdByFilteredData.add(data);
    }

    createdByState.clear();
    isInitializing.value = false;
  }

  void onChangeCreatedBy(bool value, String id, String name) {
    if (createdByFilteredData.any((e) => e.id == id)) {
      createdByFilteredData.removeWhere((e) => e.id == id);
    } else {
      createdByFilteredData.add(
        FilterUserData(id: id, name: name),
      );
    }
  }

  void onSelectCRO(FilterUserData? data) {
    if (data == null) return;

    isInitializing.value = true;
    if (croFilteredData.any((e) => e.id == data.id)) {
      croFilteredData.removeWhere((e) => e.id == data.id);
    } else {
      croFilteredData.add(data);
    }

    croState.clear();
    isInitializing.value = false;
  }

  void onSelectJobStatusFilter(String? name) {
    JobStatus? status = jobStatusList.firstWhereOrNull((e) => e.name == name);
    if (status == null) return;

    isInitializing.value = true;
    if (jobStatusFilteredData.any((e) => e.id == status.id)) {
      jobStatusFilteredData.removeWhere((e) => e.id == status.id);
    } else {
      jobStatusFilteredData.add(status);
    }

    jobStatusState.clear();
    isInitializing.value = false;
  }

  void onSelectPaymentStatusFilter(String? id) {
    final status = id?.toTaskPaymentStatus;
    if (status == null) return;

    isInitializing.value = true;
    if (paymentStatusFilteredData.any((e) => e.id == status.id)) {
      paymentStatusFilteredData.removeWhere((e) => e.id == status.id);
    } else {
      paymentStatusFilteredData.add(status);
    }

    paymentStatusState.clear();
    isInitializing.value = false;
  }

  void onSelectDocumentStatusFilter(String? id) {
    final status = id?.toTaskDocumentStatus;

    if (status == null) return;

    isInitializing.value = true;
    if (documentStatusFilteredData.any((e) => e.id == status.id)) {
      documentStatusFilteredData.removeWhere((e) => e.id == status.id);
    } else {
      documentStatusFilteredData.add(status);
    }

    documentStatusState.clear();
    isInitializing.value = false;
  }

  void onSortOrderChange() {
    isAscending(!isAscending.value);
  }

  void onFilter() {
    page.value = 1;

    onPopOverClose();
    getJobs();
  }

  void onFilterClear({bool forceRefresh = false}) {
    if (jobIdState.text.isNotEmpty ||
        dueStartDate != null ||
        dueEndDate != null ||
        agentFilterType != null ||
        agentsFilteredData.isNotEmpty ||
        clientsFilteredData.isNotEmpty ||
        assignedToFilteredData.isNotEmpty ||
        createdByFilteredData.isNotEmpty ||
        croFilteredData.isNotEmpty ||
        serviceFilteredData.isNotEmpty ||
        verticalFilteredData.isNotEmpty ||
        jobStatusFilteredData.isNotEmpty ||
        documentStatusFilteredData.isNotEmpty ||
        paymentStatusFilteredData.isNotEmpty ||
        selectedSortByType.value != JobSortByType.job ||
        !isAscending.value) {
      clientsFilteredData.clear();
      croFilteredData.clear();
      agentFilterTypeState.clear();
      agentsFilteredData.clear();
      assignedToFilteredData.clear();
      createdByFilteredData.clear();
      serviceFilteredData.clear();
      verticalFilteredData.clear();
      jobStatusFilteredData.clear();
      documentStatusFilteredData.clear();
      paymentStatusFilteredData.clear();
      jobIdState.clear();
      jobStatusState.clear();
      selectedSortByType.value = JobSortByType.job;
      isAscending.value = true;
      agentFilterType = null;
      dueStartDate = null;
      dueEndDate = null;
      dueDateState.clear();

      return onFilter();
    }

    if (forceRefresh) getJobs();
    onPopOverClose();
  }

  void onPopOverClose() {
    controllers.forEach((key, e) => e.close());
  }

  void onTapSort(JobSortByType sortBy) {
    if (sortBy == selectedSortByType.value) {
      isAscending.value = !isAscending.value;
      return onFilter();
    }

    selectedSortByType.value = sortBy;
    onFilter();
  }

  void onHoverHeader(bool value, JobHeaderType type) {
    if (value) return setHoveredHeader(type);
    hoveredHeader = null;
  }

  void setHoveredHeader(JobHeaderType type) {
    isFetchingJobs.value = true;
    if (hoveredHeader == null) {
      hoveredHeader = type.obs;
      isFetchingJobs.value = false;
      return;
    }

    hoveredHeader!.value = type;
    isFetchingJobs.value = false;
  }

  DateTime getDateToLastMoment(DateTime date) {
    return DateTime(date.year, date.month, date.day, 23, 59, 59, 999);
  }

  void getOngoingJobs() {
    onFilterClear(forceRefresh: true);
  }
}
