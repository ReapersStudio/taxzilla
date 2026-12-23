import 'dart:developer' hide Service;

import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:taxzilla_app/modules/auth/domain/usecases/auth/auth_usecase.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';
import 'package:taxzilla_app/shared/presentation/widgets/card/date_range_picker_card.dart';
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/task.dart';
import 'package:taxzilla_app/modules/jobs/domain/resources/enum/job_type.dart';
import 'package:taxzilla_app/modules/tasks/data/data_source/tasks_service.dart';
import 'package:taxzilla_app/modules/tasks/domain/resources/enum/task_header_type.dart';
import 'package:taxzilla_app/modules/tasks/domain/resources/enum/task_sort_by_types.dart';
import 'package:taxzilla_app/modules/tasks/domain/resources/enum/task_status.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/data/models/paginated_response.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_const.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_routes.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/enum/rows_per_page.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/extension_for_table.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';

class TasksController extends GetxController {
  final AuthUsecase _authUsecase;
  final DashboardController _dashboardController;
  final EventService _eventService;
  TasksService? _tasksService;

  RxList<Task> tasks = <Task>[].obs;
  RxBool isFetchingTasks = false.obs;

  RxBool isPermissionDenied = false.obs;

  RxBool showAsList = true.obs;

  Rx<TextFieldState> nameState = TextFieldState().obs;
  RxBool isCreating = false.obs;

  RxList<FilterUserData> users = <FilterUserData>[].obs;

  RxBool canFetchTasks = false.obs;

  RxInt limit = 10.obs;
  RxInt page = 1.obs;
  RxInt total = 0.obs;
  RxInt totalPage = 1.obs;

  final Rx<TextFieldState> rowsPerPageState = TextFieldState().obs;

  String get currentPage => (page.value, total.value, limit.value).getRange;

  bool get canGoToPreviousPage => page > 1;
  bool get canGoToNextPage => page < totalPage.value;

  /// Filter
  ///
  Rx<TextFieldState> sortByTypeState = TextFieldState().obs;
  Rx<TextFieldState> reasonState = TextFieldState().obs;
  Rx<TaskSortByTypes> selectedSortByType = TaskSortByTypes.createdAt.obs;
  RxBool isAscending = false.obs;

  RxBool isAccountsExpanded = false.obs;
  RxBool isCreatedByExpanded = false.obs;
  RxBool isAssignedToExpanded = false.obs;
  RxBool isServicesExpanded = false.obs;

  List<LabeledDropdownValue> sortByLists = sortByList
      .map((e) => LabeledDropdownValue(id: e.id, name: e.name))
      .toList();

  String get sortOrderType => isAscending.value ? 'asc' : 'desc';

  Rx<TextFieldState> assignedToState = TextFieldState().obs;
  RxList<FilterUserData> assignedToFilteredData = <FilterUserData>[].obs;
  Rx<TextFieldState> reportToState = TextFieldState().obs;
  RxList<FilterUserData> reportToFilteredData = <FilterUserData>[].obs;

  Rx<TextFieldState> taskNoState = TextFieldState().obs;

  Rx<TextFieldState> dueDateState = TextFieldState().obs;
  Rx<DateTime>? dueStartDate;
  Rx<DateTime>? dueEndDate;

  Rx<TextFieldState> taskStatusState = TextFieldState().obs;
  Rx<TaskStatus>? selectedTaskStatus;

  bool get isFilter =>
      assignedToFilteredData.isNotEmpty ||
      reportToFilteredData.isNotEmpty ||
      selectedTaskStatus != null ||
      selectedSortByType.value != TaskSortByTypes.createdAt ||
      isAscending.value;

  RxBool isInitializing = false.obs;

  final Map<String, PopoverController> controllers = {
    'task': PopoverController(),
    'task_no': PopoverController(),
    'date': PopoverController(),
    'assigned_to': PopoverController(),
    'report_to': PopoverController(),
    'status': PopoverController(),
  };

  Rx<TaskHeaderType>? hoveredHeader;

  final Map<String, double> columnWidths = {
    'task': 180,
    'task_no': double.nan,
    'date': 180,
    'assigned_to': 200,
    'report_to': 180,
    'status': 220,
  };
  RxBool isUpdatingColumnWidth = false.obs;

  TasksController(
    this._authUsecase,
    this._dashboardController,
    this._eventService,
  );

  @override
  void onInit() {
    super.onInit();

    _eventService.listenEvent(AppEvents.taskCreated, () {
      getTasks();
    });

    setSocket();
  }

  @override
  void onClose() {
    super.onClose();
    _tasksService?.disconnect();
  }

  void setSocket() async {
    DataResponse<String> response = await _authUsecase.getToken();
    if (response.data == null) return;

    String token = response.data!;

    _tasksService = TasksService(token);

    initSocket();
  }

  void getTasks() {
    isFetchingTasks.value = true;

    _tasksService?.getTasks(
      jobType: JobType.nonOperational,
      limit: limit.value,
      page: page.value,
      sortBy: selectedSortByType.value.id,
      sortOrder: sortOrderType,
      dueAtFrom: dueStartDate?.value,
      dueAtTo:
          dueEndDate == null ? null : getDateToLastMoment(dueEndDate!.value),
      jobId: taskNoState.text.isEmpty ? null : taskNoState.text,
      assignedTo: assignedToFilteredData.map((e) => e.id).toList(),
      reportTo: reportToFilteredData.map((e) => e.id).toList(),
      status: selectedTaskStatus?.value.name,
    );
  }

  void initSocket() {
    try {
      isFetchingTasks.value = true;

      _tasksService?.connect();

      _tasksService?.listenToEvent('connection', (data) {
        log('Tag: on connection $data');
        canFetchTasks.value = data as bool? ?? false;

        if (canFetchTasks.value) {
          getTasks();
        }
      });

      _tasksService?.listenToEvent('exception', onHandleException);

      _tasksService?.listenToEvent('tasks', onHandleTasks);

      _tasksService?.listenToEvent('task', (data) {
        log('Tag: on listen Single task $data');
        addToTasks(data);
      });

      _tasksService?.listenToEvent('task.updated', (data) {
        log('Tag: Task Updated $data');
        addToTasks(data);
      });

      _tasksService?.listenToEvent('task.status.updated', (data) {
        log('Tag: Task Status Updated $data');
        addToTasks(data);
      });

      _tasksService?.listenToEvent('task.document.approved', (data) {
        log('Tag: Task Document Approved $data');
        addToTasks(data);
      });

      _tasksService?.listenToEvent('task.document.rejected', (data) {
        log('Tag: Task Document Rejected $data');
        addToTasks(data);
      });

      _tasksService?.listenToEvent('task.document.uploaded', (data) {
        log('Tag: Task Document Uploaded $data');
        addToTasks(data);
      });
    } catch (e) {
      log('Tag: init socket error ${e.toString()}');
      Get.context?.showError(e.toString());
    }
  }

  void handleError(e) {
    log('Tag: handle error ${e.toString()}');
    isFetchingTasks.value = false;
    Get.context?.showError(e.toString());
  }

  void onHandleException(e) {
    log('Tag: handle exception ${e.toString()}');
    isFetchingTasks.value = false;
    Get.context?.showError(e.toString());
  }

  void onHandleTasks(value) {
    log('Tag: Tasks: $value');
    final response = PaginatedResponse.fromJson(
        value, (e) => Task.fromJson(e as Map<String, dynamic>));

    final List<Task> list =
        response.items?.where((e) => e.isActive == true).toList() ?? [];
    totalPage.value = getPages(response.total);
    total.value = response.total ?? 0;

    tasks.value = list;

    tasks.sort((a, b) => isAscending.value
        ? a.createdAt?.compareTo(b.createdAt ?? DateTime.now()) ?? 0
        : b.createdAt?.compareTo(a.createdAt ?? DateTime.now()) ?? 0);
    isFetchingTasks.value = false;
  }

  void addToTasks(dynamic value) {
    if (value == null) return;

    final Task task = Task.fromJson(value);

    if (tasks.any((e) => e.id == task.id)) {
      int index = tasks.indexWhere((e) => e.id == task.id);
      if (index > -1) {
        tasks.removeAt(index);
        tasks.add(task);
        tasks.sort((a, b) => isAscending.value
            ? a.createdAt?.compareTo(b.createdAt ?? DateTime.now()) ?? 0
            : b.createdAt?.compareTo(a.createdAt ?? DateTime.now()) ?? 0);
      }
      return;
    }

    tasks.add(task);
    tasks.sort((a, b) => isAscending.value
        ? a.createdAt?.compareTo(b.createdAt ?? DateTime.now()) ?? 0
        : b.createdAt?.compareTo(a.createdAt ?? DateTime.now()) ?? 0);
  }

  void onCreateTask() {
    _eventService.addEvent(AppEvents.clearCreateTask);
    Get.toNamed(AppRoutes.createTask, id: _dashboardController.id);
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

  void openTaskDetails(index) {
    String id = tasks[index].id;

    Get.toNamed(
      '${AppRoutes.tasks}/$id',
      id: _dashboardController.id,
    );
  }

  int getPages(int? length) {
    return length == null ? 1 : (length / limit.value).ceilToDouble().toInt();
  }

  void changePage(int value) {
    if (page.value == value) return;

    page.value = value;
    getTasks();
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

  // Resize Table Column

  bool onColumnResizeUpdate(ColumnResizeUpdateDetails details) {
    if (details.width < AppSizes.tableColumnMinWidth) return false;

    isUpdatingColumnWidth.value = true;
    columnWidths[details.column.columnName] = details.width;

    isUpdatingColumnWidth.value = false;

    return true;
  }

  // Update Task
  void onTaskStatusChange(String? status, String taskId) {
    _tasksService?.updateTaskStatus(taskId, status: status);
  }

  /// Filter
  ///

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

  void onSelectReportTo(FilterUserData? data) {
    if (data == null) return;

    isInitializing.value = true;
    if (reportToFilteredData.any((e) => e.id == data.id)) {
      reportToFilteredData.removeWhere((e) => e.id == data.id);
    } else {
      reportToFilteredData.add(data);
    }

    reportToState.clear();
    isInitializing.value = false;
  }

  void onSelectTaskStatus(String? name, {bool isInitial = false}) {
    TaskStatus? status = name.toTaskStatus();
    if (status == null) return;

    if (selectedTaskStatus == null) {
      selectedTaskStatus = status.obs;
      return;
    }

    selectedTaskStatus!.value = status;
  }

  void onSortOrderChange() {
    isAscending(!isAscending.value);
  }

  void onFilter() {
    page.value = 1;

    onPopOverClose();
    getTasks();
  }

  void onFilterClear() {
    if (assignedToFilteredData.isNotEmpty ||
        reportToFilteredData.isNotEmpty ||
        selectedTaskStatus != null ||
        dueStartDate?.value != null ||
        dueEndDate != null ||
        taskNoState.text.isNotEmpty ||
        selectedSortByType.value != TaskSortByTypes.createdAt ||
        isAscending.value) {
      assignedToFilteredData.clear();
      reportToFilteredData.clear();
      taskStatusState.clear();
      taskNoState.clear();
      selectedSortByType.value = TaskSortByTypes.createdAt;
      isAscending.value = false;
      selectedTaskStatus = null;
      dueStartDate = null;
      dueEndDate = null;

      return onFilter();
    }
    onPopOverClose();
  }

  void onPopOverClose() {
    controllers.forEach((key, e) => e.close());
  }

  void changedLimit(String? value) {
    RowsPerPage? rows = value.toRowsPerPage();
    if (rows == null) return;

    limit.value = rows.value;
    page.value = 1;
    getTasks();
  }

  void onHoverHeader(bool value, TaskHeaderType type) {
    if (value) return setHoveredHeader(type);
    hoveredHeader = null;
  }

  void setHoveredHeader(TaskHeaderType type) {
    isFetchingTasks.value = true;
    if (hoveredHeader == null) {
      hoveredHeader = type.obs;
      isFetchingTasks.value = false;
      return;
    }

    hoveredHeader!.value = type;
    isFetchingTasks.value = false;
  }

  void onTapSort(TaskSortByTypes sortBy) {
    if (sortBy == selectedSortByType.value) {
      isAscending.value = !isAscending.value;
      return onFilter();
    }

    selectedSortByType.value = sortBy;
    onFilter();
  }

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

  DateTime getDateToLastMoment(DateTime date) {
    return DateTime(date.year, date.month, date.day, 23, 59, 59, 999);
  }
}
