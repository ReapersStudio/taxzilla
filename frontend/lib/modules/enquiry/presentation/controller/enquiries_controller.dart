import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:taxzilla_app/modules/enquiry/domain/entities/enquiries.dart';
import 'package:taxzilla_app/modules/enquiry/domain/entities/enquiry.dart';
import 'package:taxzilla_app/modules/enquiry/domain/resources/agent_filter_type.dart';
import 'package:taxzilla_app/modules/enquiry/domain/resources/enquiry_sort_by_types.dart';
import 'package:taxzilla_app/modules/enquiry/domain/resources/enquiry_status.dart';
import 'package:taxzilla_app/modules/enquiry/domain/resources/header_type.dart';
import 'package:taxzilla_app/modules/enquiry/domain/usecases/enquiries_usecase.dart';
import 'package:taxzilla_app/modules/options/domain/resources/reason_type.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/reasons_dropdown_controller.dart';
import 'package:taxzilla_app/shared/presentation/widgets/card/date_range_picker_card.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/pages/enquiries/widgets/enquiry_status_reason_dialog.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/pages/enquiries/widgets/follow_up_reason_dialog.dart';
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';
import 'package:taxzilla_app/modules/options/domain/entities/reason.dart';
import 'package:taxzilla_app/modules/services/domain/entities/service.dart';
import 'package:taxzilla_app/modules/services/domain/entities/vertical.dart';
import 'package:taxzilla_app/modules/services/domain/resources/repeat_type.dart';
import 'package:taxzilla_app/modules/services/domain/usecases/service/service_usecase.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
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

class EnquiriesController extends GetxController {
  final EnquiriesUsecase _enquiriesUsecase;
  final ServiceUsecase _serviceUsecase;
  final DashboardController _dashboardController;
  final EventService _eventService;
  final ReasonsDropdownController _reasonsDropdownController;

  RxList<Enquiry> enquiries = <Enquiry>[].obs;
  RxBool isFetchingEnquiries = false.obs;
  RxBool isPermissionDenied = false.obs;

  RxBool isInitializing = false.obs;

  RxInt limit = 10.obs;
  RxInt page = 1.obs;
  RxInt total = 0.obs;
  RxInt totalPage = 1.obs;

  String get currentPage => (page.value, total.value, limit.value).getRange;

  bool get canGoToPreviousPage => page > 1;
  bool get canGoToNextPage => page < totalPage.value;

  Rx<TextFieldState> enquiryReasonState = TextFieldState().obs;
  Rx<TextFieldState> enquiryReasonDropdownState = TextFieldState().obs;
  Rx<TextFieldState> followupReasonState = TextFieldState().obs;
  Rx<TextFieldState> followupReasonDropdownState = TextFieldState().obs;

  Rx<Reason>? selectedEnquiryReason;
  Rx<Reason>? selectedFollowUpReason;

  RxBool isAssigning = false.obs;

  Rx<DateTime>? workPeriodEndAt;
  Rx<DateTime>? workPeriodStartAt;
  Rx<TextFieldState> workPeriodEndAtState = TextFieldState().obs;
  Rx<TextFieldState> workPeriodStartAtState = TextFieldState().obs;
  RxBool isUpdatingFollowUpDate = false.obs;
  RxBool isChangingEnquiryStatus = false.obs;

  Rx<DateTime> minimumFollowUpDate = (DateTime.now().add(2.days)).obs;

  Rx<TextFieldState> sortByTypeState = TextFieldState().obs;
  Rx<TextFieldState> enquiryStatusState = TextFieldState().obs;
  Rx<EnquirySortByTypes> selectedSortByType = EnquirySortByTypes.enquiryId.obs;
  Rx<EnquiryStatus> selectedEnquiryStatusFilter = EnquiryStatus.pending.obs;
  RxBool isAscending = true.obs;

  RxBool isAccountsExpanded = false.obs;
  RxBool isCreatedByExpanded = false.obs;
  RxBool isAssignedToExpanded = false.obs;

  String? get sortOrderType => isAscending.value ? 'asc' : 'desc';

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  Rx<TextFieldState> serviceFilterState = TextFieldState().obs;
  RxList<Service> serviceFilteredData = <Service>[].obs;

  Rx<TextFieldState> verticalFilterState = TextFieldState().obs;
  RxList<Vertical> verticalFilteredData = <Vertical>[].obs;

  Rx<TextFieldState> accountState = TextFieldState().obs;
  RxList<FilterUserData> accountsFilteredData = <FilterUserData>[].obs;

  Rx<TextFieldState> agentState = TextFieldState().obs;
  RxList<FilterUserData> agentsFilteredData = <FilterUserData>[].obs;
  Rx<AgentFilterType>? agentFilterType;
  Rx<TextFieldState> agentFilterTypeState = TextFieldState().obs;

  Rx<TextFieldState> assignedToState = TextFieldState().obs;
  RxList<FilterUserData> assignedToFilteredData = <FilterUserData>[].obs;

  Rx<TextFieldState> createdByState = TextFieldState().obs;
  RxList<FilterUserData> createdByFilteredData = <FilterUserData>[].obs;

  Rx<TextFieldState> enquiryIdState = TextFieldState().obs;
  Rx<TextFieldState> enquiredOnDateState = TextFieldState().obs;
  Rx<DateTime>? enquiredOnStartDate;
  Rx<DateTime>? enquiredOnEndDate;

  Rx<TextFieldState> followupDateState = TextFieldState().obs;
  Rx<DateTime>? followupStartDate;
  Rx<DateTime>? followupEndDate;

  Rx<HeaderType>? hoveredHeader;

  final Map<String, PopoverController> controllers = {
    'ej_no': PopoverController(),
    'enquired_on': PopoverController(),
    'agent': PopoverController(),
    'client': PopoverController(),
    'vertical': PopoverController(),
    'service': PopoverController(),
    'assigned_to': PopoverController(),
    'follow_up': PopoverController(),
    'status': PopoverController(),
  };

  bool get isFilter =>
      agentsFilteredData.isNotEmpty ||
      verticalFilteredData.isNotEmpty ||
      accountsFilteredData.isNotEmpty ||
      assignedToFilteredData.isNotEmpty ||
      createdByFilteredData.isNotEmpty ||
      serviceFilteredData.isNotEmpty ||
      selectedSortByType.value != EnquirySortByTypes.enquiryId ||
      !isAscending.value ||
      agentFilterType != null ||
      enquiredOnStartDate != null ||
      enquiredOnEndDate != null ||
      enquiryIdState.text.isNotEmpty ||
      selectedEnquiryStatusFilter.value != EnquiryStatus.pending;

  final Map<String, double> columnWidths = {
    'ej_no': 200,
    'enquired_on': 200,
    'agent': 144,
    'client': 220,
    'vertical': 220,
    'service': 220,
    'assigned_to': 220,
    'follow_up': 220,
    'status': 160,
  };
  RxBool isUpdatingColumnWidth = false.obs;

  final Rx<TextFieldState> rowsPerPageState = TextFieldState().obs;

  EnquiriesController(
    this._enquiriesUsecase,
    this._dashboardController,
    this._eventService,
    this._serviceUsecase,
    this._reasonsDropdownController,
  );

  @override
  void onInit() {
    super.onInit();

    _eventService.listenEvent(AppEvents.enquiryCreated, () {
      closeDrawer();
      getEnquiries();
    });

    _eventService.listenEvent(AppEvents.refreshEnquiries, () {
      getEnquiries();
    });

    getEnquiries();
  }

  void getEnquiries() async {
    if (isFetchingEnquiries.value) return;

    isFetchingEnquiries.value = true;

    final DataResponse<Enquiries> response =
        await _enquiriesUsecase.getEnquiries(
      accounts: accountsFilteredData.map((e) => e.id).toList(),
      assignedToIds: assignedToFilteredData.map((e) => e.id).toList(),
      createdByIds: createdByFilteredData.map((e) => e.id).toList(),
      services: serviceFilteredData.map((e) => e.id).toList(),
      agents: agentFilterType?.value == AgentFilterType.direct
          ? null
          : agentsFilteredData.map((e) => e.id).toList(),
      verticals: verticalFilteredData.map((e) => e.id).toList(),
      enquiredOnStartDate: enquiredOnStartDate?.value,
      enquiredOnEndDate: enquiredOnEndDate == null
          ? null
          : getDateToLastMoment(enquiredOnEndDate!.value),
      followupStartDate: followupStartDate?.value,
      followupEndDate: followupEndDate == null
          ? null
          : getDateToLastMoment(followupEndDate!.value),
      enquiryId: enquiryIdState.text.isEmpty ? null : enquiryIdState.text,
      managedBy: agentFilterType?.value.id,
      status: selectedEnquiryStatusFilter.value.getId,
      sortBy: selectedSortByType.value.id,
      sortOrder: sortOrderType,
      limit: limit.value,
      page: page.value,
    );

    if (response.status.isNotSuccess) {
      isFetchingEnquiries.value = false;
      isPermissionDenied.value = response.status.isPermissionDenied;
      if (isPermissionDenied.value) return;

      return Get.context
          ?.showError(TrConstants.enquiry.tr, message: response.message);
    }

    setEnquiries(response.data);

    isFetchingEnquiries.value = false;
  }

  void setEnquiries(Enquiries? data) {
    if (data == null) return;

    enquiries.value = data.items ?? [];
    page.value = data.page ?? 1;
    total.value = data.total ?? 0;
    totalPage.value = getPages(data.total);
  }

  void openDrawer() {
    if (Get.context != null && Get.context!.isMobile) {
      Get.toNamed(AppRoutes.newEnquiry, id: _dashboardController.id);
      return;
    }

    if (scaffoldKey.currentState?.isEndDrawerOpen != true) {
      scaffoldKey.currentState?.openEndDrawer();
    }
  }

  void closeDrawer() {
    if (scaffoldKey.currentState?.isEndDrawerOpen == true) {
      scaffoldKey.currentState?.closeEndDrawer();
    }
  }

  void onEndDrawerChanged(bool value) {
    if (!value) _eventService.addEvent(AppEvents.enquiryClosed);
  }

  void openEnquiry(int index) {
    Get.toNamed(
      '${AppRoutes.enquiries}/${enquiries[index].id}',
      id: _dashboardController.id,
    );
  }

  void onChangeAccount(FilterUserData? account) {
    if (account == null) return;

    if (accountsFilteredData.any((e) => e.id == account.id)) {
      accountsFilteredData.removeWhere((e) => e.id == account.id);
    } else {
      accountsFilteredData.add(account);
    }

    accountState.clear();
  }

  void onChangeAgent(FilterUserData? agent) {
    if (agent == null) return;

    if (agentsFilteredData.any((e) => e.id == agent.id)) {
      agentsFilteredData.removeWhere((e) => e.id == agent.id);
    } else {
      agentsFilteredData.add(agent);
    }

    agentState.clear();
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

  void onChangeAssignedTo(FilterUserData? user) {
    if (user == null) return;

    if (assignedToFilteredData.any((e) => e.id == user.id)) {
      assignedToFilteredData.removeWhere((e) => e.id == user.id);
    } else {
      assignedToFilteredData.add(user);
    }

    assignedToState.clear();
  }

  void onChangeCreatedBy(FilterUserData? user) {
    if (user == null) return;

    if (createdByFilteredData.any((e) => e.id == user.id)) {
      createdByFilteredData.removeWhere((e) => e.id == user.id);
    } else {
      createdByFilteredData.add(user);
    }

    createdByState.clear();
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

  void onSortOrderChange() {
    isAscending(!isAscending.value);
  }

  void onFilter() {
    page.value = 1;

    onPopOverClose();
    getEnquiries();
  }

  void onFilterClear() {
    if (agentsFilteredData.isNotEmpty ||
        verticalFilteredData.isNotEmpty ||
        accountsFilteredData.isNotEmpty ||
        assignedToFilteredData.isNotEmpty ||
        createdByFilteredData.isNotEmpty ||
        serviceFilteredData.isNotEmpty ||
        selectedSortByType.value != EnquirySortByTypes.enquiryId ||
        !isAscending.value ||
        agentFilterType != null ||
        enquiredOnStartDate != null ||
        enquiredOnEndDate != null ||
        followupStartDate != null ||
        followupEndDate != null ||
        enquiryIdState.text.isNotEmpty ||
        selectedEnquiryStatusFilter.value != EnquiryStatus.pending) {
      agentsFilteredData.clear();
      verticalFilteredData.clear();
      accountsFilteredData.clear();
      assignedToFilteredData.clear();
      createdByFilteredData.clear();
      serviceFilteredData.clear();
      enquiryStatusState.clear();
      agentFilterTypeState.clear();
      enquiryIdState.clear();
      enquiredOnDateState.clear();
      followupDateState.clear();
      selectedSortByType.value = EnquirySortByTypes.enquiryId;
      selectedEnquiryStatusFilter.value = EnquiryStatus.pending;
      isAscending.value = true;
      agentFilterType = null;
      enquiredOnStartDate = null;
      enquiredOnEndDate = null;
      followupStartDate = null;
      followupEndDate = null;

      return onFilter();
    }
    onPopOverClose();
  }

  void onPopOverClose() {
    controllers.forEach((key, e) => e.close());
  }

  void onEnquiryStatusFilterChange(String? id) {
    EnquiryStatus? status = id.toEnquiryStatus;
    if (status == null) return;

    selectedEnquiryStatusFilter.value = status;
  }

  void onSelectEnquiryStatus(String? statusId, String id) async {
    EnquiryStatus? status = statusId.toEnquiryStatus;

    if (status == null) return;

    if (status == EnquiryStatus.pending) {
      return changeEnquiryStatus(status, id);
    }

    if (status == EnquiryStatus.ongoing) {
      return changeEnquiryToOngoing(id);
    }

    await _reasonsDropdownController.getReasons(
        type: ReasonType.enquiryCancelled);

    Get.dialog(
      EnquiryStatusReasonDialog(
        enquiryId: id,
        statusId: statusId,
      ),
    ).whenComplete(() => closeReasonDialog());
  }

  void changeEnquiryToOngoing(String id) async {
    Enquiry? enquiry = enquiries.firstWhereOrNull((e) => e.id == id);

    if (enquiry?.service?.id == null) {
      return Get.context
          ?.showError(TrConstants.unableToFindTheServiceOfEnquiry.tr);
    }

    DataResponse<Service> response =
        await _serviceUsecase.getServiceDetailsById(enquiry!.service!.id);

    Service? service = response.data;

    if (service == null) {
      return Get.context?.showError(TrConstants.unableToFetchTheService.tr);
    }

    if (service.repeatType.toRepeatType != RepeatType.once) {
      final startAt = await selectDate(
          workPeriodStartAt?.value, 'Work Start At',
          firstDate: AppConstants.firstDate);
      if (startAt == null) return;
      setWorkPeriodStartAt(startAt);

      final endAt = await selectDate(workPeriodEndAt?.value, 'Work End At',
          firstDate: AppConstants.firstDate);
      if (endAt == null) return;
      setWorkPeriodEndAt(endAt);

      return changeEnquiryStatus(EnquiryStatus.ongoing, id,
          needWorkPeriod: true);
    }
    return changeEnquiryStatus(EnquiryStatus.ongoing, id);
  }

  void onEnquiryStatusChange(String? statusId, String id) {
    EnquiryStatus? status = statusId.toEnquiryStatus;

    if (status == null) return;
    if (status == EnquiryStatus.ongoing || !_isEnquiryReasonValid) return;

    changeEnquiryStatus(status, id,
        reason: selectedEnquiryReason?.value.reason == 'Other'
            ? enquiryReasonState.text
            : selectedEnquiryReason?.value.reason ?? '');
  }

  bool get _isEnquiryReasonValid {
    if (selectedEnquiryReason == null) {
      enquiryReasonDropdownState.error(TrConstants.reasonCannotBeEmpty.tr);
      return false;
    }
    enquiryReasonDropdownState.clearError();

    if (selectedEnquiryReason?.value.reason == 'Other' &&
        enquiryReasonState.text.isEmpty) {
      enquiryReasonState.error(TrConstants.reasonCannotBeEmpty.tr);
      return false;
    }

    enquiryReasonState.clearError();

    return true;
  }

  void changeEnquiryStatus(EnquiryStatus status, String enquiryId,
      {String? reason, bool needWorkPeriod = false}) async {
    if (isChangingEnquiryStatus.value) return;

    if (needWorkPeriod &&
        (workPeriodEndAt == null || workPeriodStartAt == null)) {
      return;
    }

    isChangingEnquiryStatus.value = true;

    final DataResponse response = await _enquiriesUsecase.changeStatus(
      id: enquiryId,
      status: status.id,
      reason: reason,
      endAt: needWorkPeriod ? workPeriodEndAt!.value : null,
      startAt: needWorkPeriod ? workPeriodStartAt!.value : null,
    );

    if (response.status.isNotSuccess) {
      isChangingEnquiryStatus.value = false;
      return Get.context
          ?.showError(TrConstants.enquiryStatus.tr, message: response.message);
    }

    isChangingEnquiryStatus.value = false;
    Get.context?.showSuccess(response.message);
    getEnquiries();
    Get.back();
  }

  void onSelectEmployee(String enquiryId, FilterUserData? employee) {
    if (employee == null) return;

    assignToEmployee(enquiryId, employee.id);
  }

  void assignToEmployee(String id, String assignedTo) async {
    if (isAssigning.value) return;

    isAssigning.value = true;

    final DataResponse response =
        await _enquiriesUsecase.assignEmployee(id, assignedTo);

    if (response.status.isNotSuccess) {
      isAssigning.value = false;
      return Get.context
          ?.showError(TrConstants.assignedTo.tr, message: response.message);
    }
    isAssigning.value = false;
    Get.context?.showSuccess(response.message);
    getEnquiries();
  }

  DateTime? getInitialTime(DateTime? date) {
    if (date == null) return minimumFollowUpDate.value;

    final diff = date.difference(minimumFollowUpDate.value);

    if (diff.inDays < 0) return minimumFollowUpDate.value;

    return date;
  }

  void selectFollowUpDate(String id) async {
    Enquiry? enquiry = enquiries.firstWhereOrNull((e) => e.id == id);

    if (enquiry == null) return;

    final followUpDate = enquiry.followup;

    if (Get.context == null) return;

    final selectedDate = await showDatePicker(
      context: Get.context!,
      lastDate: AppConstants.lastDate,
      firstDate: minimumFollowUpDate.value,
      initialDate: getInitialTime(followUpDate),
    );

    if (selectedDate == null) return;

    final time = await showTimePicker(
          context: Get.context!,
          initialTime: TimeOfDay(
              hour: followUpDate?.hour ?? 0, minute: followUpDate?.minute ?? 0),
          builder: (BuildContext context, Widget? child) {
            return MediaQuery(
              data:
                  MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
              child: child ?? const SizedBox(),
            );
          },
        ) ??
        TimeOfDay.now();

    final date = DateTime(selectedDate.year, selectedDate.month,
        selectedDate.day, time.hour, time.minute);

    await _reasonsDropdownController.getReasons(
        type: ReasonType.enquiryFollowup);

    Get.dialog(FollowUpReasonDialog(
      enquiryId: id,
      date: date,
    )).whenComplete(() => closeReasonDialog());
  }

  DateTime getDate(DateTime selectedDate, TimeOfDay? selectedTime) {
    final TimeOfDay time = selectedTime ?? TimeOfDay.now();

    final DateTime date = DateTime(selectedDate.year, selectedDate.month,
        selectedDate.day, time.hour, time.minute);

    return date;
  }

  Future<DateTime?> selectDate(
    DateTime? initialDate,
    String title, {
    DateTime? firstDate,
  }) async {
    if (Get.context == null) return null;

    return await showDatePicker(
      context: Get.context!,
      lastDate: AppConstants.lastDate,
      firstDate: firstDate ?? DateTime.now(),
      helpText: title,
      initialDate: initialDate ?? DateTime.now(),
    );
  }

  void setWorkPeriodEndAt(DateTime? selectedDate) {
    if (selectedDate == null) return;

    workPeriodEndAtState.value.controller.text = selectedDate.toDDMMMYYYY;

    if (workPeriodEndAt == null) {
      workPeriodEndAt = selectedDate.obs;
      return;
    }

    workPeriodEndAt!.value = selectedDate;
  }

  void setWorkPeriodStartAt(DateTime? selectedDate) {
    if (selectedDate == null) return;

    workPeriodStartAtState.value.controller.text = selectedDate.toDDMMMYYYY;

    if (workPeriodStartAt == null) {
      workPeriodStartAt = selectedDate.obs;
      return;
    }

    workPeriodStartAt!.value = selectedDate;
  }

  bool get _isFollowUpReasonValid {
    if (selectedFollowUpReason == null) {
      followupReasonDropdownState.error(TrConstants.reasonCannotBeEmpty.tr);
      return false;
    }
    followupReasonDropdownState.clearError();

    if (selectedFollowUpReason?.value.reason == 'Other' &&
        followupReasonState.text.isEmpty) {
      followupReasonState.error(TrConstants.reasonCannotBeEmpty.tr);
      return false;
    }

    followupReasonState.clearError();

    return true;
  }

  void updateFollowUpDate(DateTime? date, String id) async {
    if (isUpdatingFollowUpDate.value || !_isFollowUpReasonValid) return;

    if (date == null) {
      return Get.context?.showError('Date not found');
    }

    isUpdatingFollowUpDate.value = true;

    final DataResponse response = await _enquiriesUsecase.updateFollowUpDate(
        id: id,
        followup: date,
        reason: selectedFollowUpReason?.value.reason == 'Other'
            ? followupReasonState.text
            : selectedFollowUpReason?.value.reason ?? '');

    if (response.status.isNotSuccess) {
      isUpdatingFollowUpDate.value = false;
      return Get.context
          ?.showError(TrConstants.followUpDate.tr, message: response.message);
    }

    isUpdatingFollowUpDate.value = false;
    Get.context?.showSuccess(response.message);
    Get.back();
    getEnquiries();
  }

  void closeReasonDialog() {
    enquiryReasonState.clear();
    followupReasonState.clear();
    enquiryReasonDropdownState.clear();
    followupReasonDropdownState.clear();

    selectedEnquiryReason = null;
    selectedFollowUpReason = null;

    isUpdatingFollowUpDate.value = false;
    isChangingEnquiryStatus.value = false;
  }

  Future<DateTime?> getDateTime(
      {DateTime? lastDate, DateTime? firstDate, DateTime? initialDate}) async {
    if (Get.context == null) return null;
    final DateTime? date = await showDatePicker(
      context: Get.context!,
      lastDate: lastDate ?? AppConstants.lastDate,
      firstDate: firstDate ?? DateTime.now(),
      initialDate: initialDate ?? DateTime.now(),
    );

    if (date == null) return null;

    final time = await showTimePicker(
          context: Get.context!,
          initialTime: TimeOfDay(
              hour: initialDate?.hour ?? 0, minute: initialDate?.minute ?? 0),
          builder: (BuildContext context, Widget? child) {
            return MediaQuery(
              data:
                  MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
              child: child ?? const SizedBox(),
            );
          },
        ) ??
        TimeOfDay.now();

    return DateTime(date.year, date.month, date.day, time.hour, time.minute);
  }

  int getPages(int? length) {
    return length == null ? 1 : (length / limit.value).ceilToDouble().toInt();
  }

  void changePage(int value) {
    page.value = value;
    getEnquiries();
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
    getEnquiries();
  }

  bool onColumnResizeUpdate(ColumnResizeUpdateDetails details) {
    if (details.width < AppSizes.tableColumnMinWidth) return false;

    isUpdatingColumnWidth.value = true;
    columnWidths[details.column.columnName] = details.width;

    isUpdatingColumnWidth.value = false;

    return true;
  }

  void onSelectFollowUpReason(Reason? reason) {
    if (reason == null) {
      Get.context?.showError('Unable to find the Reason');
      return;
    }

    isFetchingEnquiries.value = true;
    followupReasonDropdownState.value.controller.text = reason.reason ?? '';
    if (selectedFollowUpReason == null) {
      selectedFollowUpReason = reason.obs;
      isFetchingEnquiries.value = false;

      return;
    }

    selectedFollowUpReason!.value = reason;
    isFetchingEnquiries.value = false;
  }

  void onSelectEnquiryReason(Reason? reason) {
    if (reason == null) {
      Get.context?.showError('Unable to find the Reason');
      return;
    }

    isFetchingEnquiries.value = true;
    enquiryReasonDropdownState.value.controller.text = reason.reason ?? '';
    if (selectedEnquiryReason == null) {
      selectedEnquiryReason = reason.obs;
      isFetchingEnquiries.value = false;

      return;
    }

    selectedEnquiryReason!.value = reason;
    isFetchingEnquiries.value = false;
  }

  void onTapSort(EnquirySortByTypes sortBy) {
    if (sortBy == selectedSortByType.value) {
      isAscending.value = !isAscending.value;
      return onFilter();
    }

    selectedSortByType.value = sortBy;
    onFilter();
  }

  void onSelectEnquiredOnFilter() async {
    if (Get.context == null) return;

    DateTimeRange? range = await showDateRangePicker(
      context: Get.context!,
      firstDate: AppConstants.firstDate,
      lastDate: AppConstants.lastDate,
      currentDate: DateTime.now(),
      barrierColor: Get.theme.hoverColor,
      initialDateRange: DateTimeRange(
        start: enquiredOnStartDate?.value ?? DateTime.now(),
        end: enquiredOnEndDate?.value ?? DateTime.now(),
      ),
      confirmText: TrConstants.save.tr,
      initialEntryMode: DatePickerEntryMode.calendarOnly,
      builder: (context, child) {
        if (child == null) return const SizedBox();

        return DateRangePickerCard(child: child);
      },
    );

    if (range == null) return;
    enquiredOnDateState.value.controller.text =
        '${range.start.toDDMMMYYYY} - ${range.end.toDDMMMYYYY}';

    setEnquiredOnStartDate(range.start);
    setEnquiredOnEndDate(range.end);
  }

  void setEnquiredOnStartDate(DateTime? date) {
    if (date == null) return;

    if (enquiredOnStartDate == null) {
      enquiredOnStartDate = date.obs;
      return;
    }

    enquiredOnStartDate!.value = date;
  }

  void setEnquiredOnEndDate(DateTime? date) {
    if (date == null) return;

    if (enquiredOnEndDate == null) {
      enquiredOnEndDate = date.obs;
      return;
    }

    enquiredOnEndDate!.value = date;
  }

  void onHoverHeader(bool value, HeaderType type) {
    if (value) return setHoveredHeader(type);
    hoveredHeader = null;
  }

  void setHoveredHeader(HeaderType type) {
    isFetchingEnquiries.value = true;
    if (hoveredHeader == null) {
      hoveredHeader = type.obs;
      isFetchingEnquiries.value = false;
      return;
    }

    hoveredHeader!.value = type;
    isFetchingEnquiries.value = false;
  }

  void onSelectFollowUpFilter() async {
    if (Get.context == null) return;

    DateTimeRange? range = await showDateRangePicker(
      context: Get.context!,
      firstDate: AppConstants.firstDate,
      lastDate: AppConstants.lastDate,
      currentDate: DateTime.now(),
      barrierColor: Get.theme.hoverColor,
      initialDateRange: DateTimeRange(
        start: followupStartDate?.value ?? DateTime.now(),
        end: followupEndDate?.value ?? DateTime.now(),
      ),
      confirmText: TrConstants.save.tr,
      initialEntryMode: DatePickerEntryMode.calendarOnly,
      builder: (context, child) {
        if (child == null) return const SizedBox();

        return DateRangePickerCard(child: child);
      },
    );

    if (range == null) return;
    followupDateState.value.controller.text =
        '${range.start.toDDMMMYYYY} - ${range.end.toDDMMMYYYY}';

    setFollowUpStartDate(range.start);
    setFollowUpEndDate(range.end);
  }

  void setFollowUpStartDate(DateTime? date) {
    if (date == null) return;

    if (followupStartDate == null) {
      followupStartDate = date.obs;
      return;
    }

    followupStartDate!.value = date;
  }

  void setFollowUpEndDate(DateTime? date) {
    if (date == null) return;

    if (followupEndDate == null) {
      followupEndDate = date.obs;
      return;
    }

    followupEndDate!.value = date;
  }

  DateTime getDateToLastMoment(DateTime date) {
    return DateTime(date.year, date.month, date.day, 23, 59, 59, 999);
  }
}
