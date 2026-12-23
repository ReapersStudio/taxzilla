import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/service_textfields.dart';
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/modules/passwords/domain/entities/password_site.dart';
import 'package:taxzilla_app/modules/services/data/model/request/service/process_request.dart';
import 'package:taxzilla_app/modules/services/data/model/service_item.dart';
import 'package:taxzilla_app/modules/services/data/model/textfileds/cro_based_assign_to_textfield.dart';
import 'package:taxzilla_app/modules/services/data/model/textfileds/precess_textfields.dart';
import 'package:taxzilla_app/modules/services/domain/entities/process.dart';
import 'package:taxzilla_app/modules/services/domain/entities/recur_at.dart';
import 'package:taxzilla_app/modules/services/domain/entities/recur_period.dart';
import 'package:taxzilla_app/modules/services/domain/entities/service.dart';
import 'package:taxzilla_app/modules/services/domain/entities/vertical.dart';
import 'package:taxzilla_app/modules/services/domain/resources/process_assign_type.dart';
import 'package:taxzilla_app/modules/services/domain/resources/recur_month_of_half_yearly.dart';
import 'package:taxzilla_app/modules/services/domain/resources/recur_month_of_quarter.dart';
import 'package:taxzilla_app/modules/services/domain/resources/recur_month_of_year.dart';
import 'package:taxzilla_app/modules/services/domain/resources/recur_period_type.dart';
import 'package:taxzilla_app/modules/services/domain/resources/recur_period_enum.dart';
import 'package:taxzilla_app/modules/services/domain/resources/recurrence_frequency.dart';
import 'package:taxzilla_app/modules/services/domain/resources/repeat_type.dart';
import 'package:taxzilla_app/modules/services/domain/resources/week_days.dart';
import 'package:taxzilla_app/modules/services/domain/resources/week_of_month.dart';
import 'package:taxzilla_app/modules/services/domain/usecases/service/service_usecase.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/service_detail/widgets/reject_service_alert.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class ServiceController extends GetxController
    with GetTickerProviderStateMixin {
  final ServiceUsecase _serviceUsecase;
  final DashboardController _dashboardController;
  final EventService _eventService;

  Rx<TextFieldState> nameState = TextFieldState().obs;
  Rx<TextFieldState> descriptionState = TextFieldState().obs;
  Rx<TextFieldState> repeatTypeState = TextFieldState().obs;

  Rx<TextFieldState> sitesState = TextFieldState().obs;
  RxList<PasswordSite> selectedSites = <PasswordSite>[].obs;

  Rx<Vertical>? selectedVertical;
  Rx<TextFieldState> verticalState = TextFieldState().obs;

  /// For RecurAt
  List<WeekDays> get days => WeekDays.values;

  bool isSelectedDay(int id) => selectedWeekDays.any((e) => e == id);
  RxList<int> selectedWeekDays = <int>[].obs;

  Rx<TextFieldState> recurrenceFrequencyState = TextFieldState().obs;
  Rx<TextFieldState> recurrenceIntervalState = TextFieldState().obs;
  Rx<TextFieldState> dayOfMonthState = TextFieldState().obs;
  Rx<TextFieldState> dayOfYearState = TextFieldState().obs;
  Rx<TextFieldState> weekOfMonthState = TextFieldState().obs;
  Rx<TextFieldState> monthOfQuarterState = TextFieldState().obs;
  Rx<TextFieldState> monthOfHalfYearlyState = TextFieldState().obs;
  Rx<TextFieldState> monthOfYearState = TextFieldState().obs;
  Rx<RepeatType> selectedRepeatType = RepeatType.once.obs;
  Rx<RecurPeriodType>? selectedRecurPeriodType;
  Rx<TextFieldState> recurPeriodTypeState = TextFieldState().obs;
  Rx<RecurPeriodEnum>? selectedRecurPeriod;
  Rx<TextFieldState> recurPeriodState = TextFieldState().obs;
  Rx<RecurMonthOfHalfYearly>? selectedRecurMonthOfHalfYearly;
  Rx<RecurMonthOfQuarter>? selectedRecurMonthOfQuarter;
  Rx<RecurMonthOfYear>? selectedRecurMonthOfYear;
  Rx<WeekOfMonth>? selectedWeekOfMonth;
  Rx<RecurrenceFrequency> selectedRecurrenceFrequency =
      RecurrenceFrequency.daily.obs;

  /// Process
  late Rx<ProcessTextfields> processTextfields;

  RxList<ServiceTextfields> serviceTextfields = <ServiceTextfields>[].obs;
  RxList<ServiceItem> selectedServices = <ServiceItem>[].obs;
  RxBool isInitializing = false.obs;
  RxBool isAddingCompliantService = false.obs;
  RxBool isRemovingCompliantService = false.obs;

  RxBool isCreatingService = false.obs;
  RxBool isActivatingOrDeactivating = false.obs;
  RxBool isUpdating = false.obs;

  RxString id = ''.obs;
  Rx<Service>? service;
  RxBool isFetchingService = false.obs;

  RxBool isApproving = false.obs;
  RxBool isRejecting = false.obs;

  Rx<TextFieldState> serviceForMigrationState = TextFieldState().obs;
  Rx<Service>? selectedServiceForMigration;

  bool get canApproveOrRejectService =>
      _dashboardController
          .employeePermissions?.value.services?.service?.approveService ??
      false;

  late final TabController tabController;
  RxInt selectedTab = 0.obs;

  ServiceController(
    this._serviceUsecase,
    this._dashboardController,
    this._eventService,
  );

  @override
  void onInit() async {
    super.onInit();

    _eventService.listenEvent(
        AppEvents.serviceUpdated, () => getServiceDetails());

    processTextfields = getProcessTextfieldsFromProcesses().obs;

    final args = Get.arguments as Map<String, dynamic>?;

    final vertical = args?['vertical'] as Vertical?;
    final name = args?['name'] as String?;

    setServiceForCreate(name: name, vertical: vertical);

    Uri currentRoute = Uri.parse(_dashboardController.currentRoute.toString());
    id.value = currentRoute.pathSegments.last;

    tabController = TabController(length: 3, vsync: this);
    tabController.addListener(() {
      selectedTab.value = tabController.index;
    });

    if (isValidObjectId(id.value)) {
      getServiceDetails();
      return;
    }

    addServiceTextFields(isInitial: true);
  }

  void onChangeTab(bool isSelected, int tab) {
    tabController.index = tab;
  }

  bool isValidObjectId(String id) {
    if (id.length != 24) return false;
    return RegExp(r'^[0-9a-fA-F]+$').hasMatch(id);
  }

  void setServiceForCreate({String? name, Vertical? vertical}) {
    nameState.value.controller.text = name ?? '';
    onSelectVertical(vertical);
  }

  void getServiceDetails() async {
    if (!isValidObjectId(id.value)) return;

    if (isFetchingService.value) return;

    isFetchingService.value = true;

    final response = await _serviceUsecase.getServiceDetailsById(id.value);

    if (response.status.isNotSuccess) {
      isFetchingService.value = false;
      return Get.context?.showError(response.message);
    }

    isFetchingService.value = false;
    setService(response.data);
  }

  void setService(Service? data) {
    if (data == null) return;
    _eventService.addEventWithData(
        AppEvents.getServicesOfVertical, {'vertical': data.vertical?.id});

    nameState.value.controller.text = data.name ?? '';
    descriptionState.value.controller.text = data.description ?? '';
    selectedSites.value = data.sites ?? [];
    serviceTextfields.value =
        toServiceTextFields(data.compliantServices?.services ?? []);

    if (serviceTextfields.isNotEmpty) setServiceItem();
    addServiceTextFields(isInitial: true);

    onSelectVertical(data.vertical);
    onSelectRepeatType(data.repeatType);
    onSelectRecurrenceFrequency(data.recurAt?.type);
    onSelectRecurPeriod(data.recurPeriod?.period);
    onSelectRecurPeriodType(data.recurPeriod?.type);
    recurrenceIntervalState.value.controller.text =
        data.recurAt?.interval?.toString() ?? '';
    selectedWeekDays.value = data.recurAt?.dayOfWeek ?? [];
    dayOfMonthState.value.controller.text =
        data.recurAt?.dayOfMonth?.toString() ?? '';
    dayOfYearState.value.controller.text =
        data.recurAt?.dayOfYear?.toString() ?? '';
    onSelectWeekOfMonth(data.recurAt?.weekOfMonth?.toString());
    onSelectRecurMonthOfQuarter(data.recurAt?.monthOfQuarter?.toString());
    onSelectRecurMonthOfHalfYearly(data.recurAt?.monthOfHalfYearly?.toString());
    onSelectRecurMonthOfyear(data.recurAt?.monthOfYear?.toString());

    processTextfields.value =
        getProcessTextfieldsFromProcesses(process: data.process);

    if (service == null) {
      service = data.obs;
      return;
    }

    service!.value = data;
  }

  void onActivateDeactivate() async {
    if (service == null || isActivatingOrDeactivating.value) return;

    isActivatingOrDeactivating.value = true;

    final DataResponse<Service> response = service!.value.isActive == true
        ? await _serviceUsecase.deactivateService(service!.value.id)
        : await _serviceUsecase.activateService(service!.value.id);

    handleResponse(response);
  }

  bool get _isCreateServiceValid {
    if (isCreatingService.value || isUpdating.value) return false;

    if (nameState.text.isEmpty) {
      nameState.error(TrConstants.serviceNameCannotBeEmpty.tr);
      return false;
    }
    nameState.clearError();

    if (selectedVertical == null) {
      verticalState.error(TrConstants.verticalNameCannotBeEmpty.tr);
      return false;
    }
    verticalState.clearError();

    return true;
  }

  void createOrUpdateService() {
    return service != null ? updateService() : createService();
  }

  void updateService() async {
    if (!_isCreateServiceValid) return;

    isUpdating.value = true;

    final DataResponse<Service> response = await _serviceUsecase.updateService(
      id: service!.value.id,
      name: nameState.text,
      description: descriptionState.text,
      verticalId: selectedVertical!.value.id,
      repeatType: selectedRepeatType.value.id,
      sites: selectedSites.isEmpty
          ? null
          : selectedSites.map((e) => e.id).toList(),
      recurPeriod: RecurPeriod(
        period: selectedRecurPeriod?.value.id,
        type: selectedRecurPeriodType?.value.id,
      ),
      recurAt: selectedRepeatType.value == RepeatType.once
          ? null
          : RecurAt(
              type: selectedRecurrenceFrequency.value.id,
              dayOfMonth: !selectedRecurrenceFrequency
                          .value.permissions.showDayOfMonth ||
                      dayOfMonthState.text.isEmpty
                  ? null
                  : int.tryParse(dayOfMonthState.text),
              dayOfYear: !selectedRecurrenceFrequency
                          .value.permissions.showDayOfYear ||
                      dayOfYearState.text.isEmpty
                  ? null
                  : int.tryParse(dayOfYearState.text),
              interval:
                  !selectedRecurrenceFrequency.value.permissions.showInterval ||
                          recurrenceIntervalState.text.isEmpty
                      ? null
                      : int.tryParse(recurrenceIntervalState.text),
              monthOfHalfYearly: !selectedRecurrenceFrequency
                      .value.permissions.showMonthOfHalfYearly
                  ? null
                  : selectedRecurMonthOfHalfYearly?.value.value,
              monthOfQuarter: !selectedRecurrenceFrequency
                      .value.permissions.showMonthOfQuarter
                  ? null
                  : selectedRecurMonthOfQuarter?.value.value,
              dayOfWeek: !selectedRecurrenceFrequency
                          .value.permissions.showDaysOfWeek ||
                      selectedWeekDays.isEmpty
                  ? null
                  : selectedWeekDays,
              monthOfYear:
                  !selectedRecurrenceFrequency.value.permissions.showMonthOfYear
                      ? null
                      : selectedRecurMonthOfYear?.value.value,
              weekOfMonth: selectedWeekOfMonth?.value.value,
            ),
      process: getProcessFromTextFields(),
    );

    handleResponse(response);
  }

  void createService() async {
    if (!_isCreateServiceValid) return;

    isCreatingService(true);

    final DataResponse<Service> response = await _serviceUsecase.createService(
      name: nameState.text,
      description: descriptionState.text,
      vertical: selectedVertical!.value.id,
      repeatType: selectedRepeatType.value.id,
      compliantServices: getServicesFromTextfields().isEmpty
          ? null
          : getServicesFromTextfields().map((e) => e.id).toList(),
      sites: selectedSites.isEmpty
          ? null
          : selectedSites.map((e) => e.id).toList(),
      recurPeriod: RecurPeriod(
        period: selectedRecurPeriod?.value.id,
        type: selectedRecurPeriodType?.value.id,
      ),
      recurAt: selectedRepeatType.value == RepeatType.once
          ? null
          : RecurAt(
              type: selectedRecurrenceFrequency.value.id,
              dayOfMonth: !selectedRecurrenceFrequency
                          .value.permissions.showDayOfMonth ||
                      dayOfMonthState.text.isEmpty
                  ? null
                  : int.tryParse(dayOfMonthState.text),
              dayOfYear: !selectedRecurrenceFrequency
                          .value.permissions.showDayOfYear ||
                      dayOfYearState.text.isEmpty
                  ? null
                  : int.tryParse(dayOfYearState.text),
              interval:
                  !selectedRecurrenceFrequency.value.permissions.showInterval ||
                          recurrenceIntervalState.text.isEmpty
                      ? null
                      : int.tryParse(recurrenceIntervalState.text),
              monthOfHalfYearly: !selectedRecurrenceFrequency
                      .value.permissions.showMonthOfHalfYearly
                  ? null
                  : selectedRecurMonthOfHalfYearly?.value.value,
              monthOfQuarter: !selectedRecurrenceFrequency
                      .value.permissions.showMonthOfQuarter
                  ? null
                  : selectedRecurMonthOfQuarter?.value.value,
              dayOfWeek: !selectedRecurrenceFrequency
                          .value.permissions.showDaysOfWeek ||
                      selectedWeekDays.isEmpty
                  ? null
                  : selectedWeekDays,
              monthOfYear:
                  !selectedRecurrenceFrequency.value.permissions.showMonthOfYear
                      ? null
                      : selectedRecurMonthOfYear?.value.value,
              weekOfMonth: selectedWeekOfMonth?.value.value,
            ),
      process: getProcessFromTextFields(),
    );

    handleResponse(response, isCreate: true);
  }

  void handleResponse(DataResponse<Service> response,
      {String? title, bool isCreate = false}) {
    if (response.status.isNotSuccess) {
      isCreatingService(false);
      isUpdating.value = false;
      isActivatingOrDeactivating(false);
      return Get.context?.showError(response.message ?? '');
    }

    Get.context?.showSuccess(response.message ?? '');
    clear();

    _eventService.addEvent(AppEvents.refreshServices);

    if (isCreate) return Get.back(id: _dashboardController.id);

    setService(response.data);
  }

  void onSelectVertical(Vertical? vertical) {
    if (vertical == null) return;

    isFetchingService.value = true;
    verticalState.value.controller.text = vertical.name ?? '';

    if (selectedVertical != null) {
      selectedVertical!(vertical);
      isFetchingService.value = false;
      return;
    }

    selectedVertical = vertical.obs;
    isFetchingService.value = false;
  }

  void clearVertical() async {
    selectedVertical = null;
    verticalState.clear();
  }

  void onSelectRepeatType(String? id) {
    if (id == null) return;

    RepeatType? repeatType = id.toRepeatType;

    if (repeatType == null) return;

    isFetchingService.value = true;
    repeatTypeState.value.controller.text = repeatType.name;

    selectedRepeatType.value = repeatType;
    isFetchingService.value = false;
  }

  void onSelectRecurrenceFrequency(String? id) {
    if (id == null) return;

    RecurrenceFrequency? recurrenceFrequency = id.toRecurrenceFrequency;

    if (recurrenceFrequency == null) return;
    isFetchingService.value = true;
    recurrenceFrequencyState.value.controller.text = recurrenceFrequency.name;

    selectedRecurrenceFrequency.value = recurrenceFrequency;
    isFetchingService.value = false;
  }

  void onSelectRecurMonthOfHalfYearly(String? id) {
    if (id == null) return;

    RecurMonthOfHalfYearly? recurMonthOfHalfYearly =
        id.toRecurMonthOfHalfYearly();
    if (recurMonthOfHalfYearly == null) return;
    isFetchingService.value = true;
    monthOfHalfYearlyState.value.controller.text = recurMonthOfHalfYearly.name;

    if (selectedRecurMonthOfHalfYearly == null) {
      selectedRecurMonthOfHalfYearly = recurMonthOfHalfYearly.obs;
      isFetchingService.value = false;
      return;
    }

    selectedRecurMonthOfHalfYearly!.value = recurMonthOfHalfYearly;
    isFetchingService.value = false;
  }

  void onSelectRecurMonthOfQuarter(String? id) {
    if (id == null) return;

    RecurMonthOfQuarter? recurMonthOfQuarter = id.toRecurMonthOfQuarter();
    if (recurMonthOfQuarter == null) return;
    isFetchingService.value = true;
    monthOfQuarterState.value.controller.text = recurMonthOfQuarter.name;

    if (selectedRecurMonthOfQuarter == null) {
      selectedRecurMonthOfQuarter = recurMonthOfQuarter.obs;
      isFetchingService.value = false;
      return;
    }

    selectedRecurMonthOfQuarter!.value = recurMonthOfQuarter;
    isFetchingService.value = false;
  }

  void onSelectRecurMonthOfyear(String? id) {
    if (id == null) return;

    RecurMonthOfYear? recurMonthOfYear = id.toRecurMonthOfYear();
    if (recurMonthOfYear == null) return;
    isFetchingService.value = true;
    monthOfYearState.value.controller.text = recurMonthOfYear.name;
    if (selectedRecurMonthOfYear == null) {
      selectedRecurMonthOfYear = recurMonthOfYear.obs;
      isFetchingService.value = false;
      return;
    }

    selectedRecurMonthOfYear!.value = recurMonthOfYear;
    isFetchingService.value = false;
  }

  void onSelectWeekOfMonth(String? id) {
    if (id == null) return;

    WeekOfMonth? weekOfMonth = id.toWeekOfMonth();
    if (weekOfMonth == null) return;
    isFetchingService.value = true;
    weekOfMonthState.value.controller.text = weekOfMonth.name;
    if (selectedWeekOfMonth == null) {
      selectedWeekOfMonth = weekOfMonth.obs;
      isFetchingService.value = false;
      return;
    }

    selectedWeekOfMonth!.value = weekOfMonth;
    isFetchingService.value = false;
  }

  void onSelectProcessWeekOfMonth(String? id) {
    if (id == null) return;

    WeekOfMonth? weekOfMonth = id.toWeekOfMonth();

    if (weekOfMonth == null) return;

    isFetchingService.value = true;
    processTextfields.value.weekOfMonthState.controller.text = weekOfMonth.name;
    processTextfields.value.weekOfMonth = weekOfMonth;

    isFetchingService.value = false;
  }

  void onSelectRecurPeriod(String? id) {
    if (id == null) return;

    RecurPeriodEnum? recurPeriod = id.toRecurPeriodEnum();

    if (recurPeriod == null) return;
    isFetchingService.value = true;
    recurPeriodState.value.controller.text = recurPeriod.name;

    if (selectedRecurPeriod == null) {
      selectedRecurPeriod = recurPeriod.obs;
      isFetchingService.value = false;
      return;
    }

    selectedRecurPeriod!.value = recurPeriod;
    isFetchingService.value = false;
  }

  void onSelectRecurPeriodType(String? id) {
    if (id == null) return;

    RecurPeriodType? recurPeriodType = id.toRecurPeriodType();

    if (recurPeriodType == null) return;
    isFetchingService.value = true;
    recurPeriodTypeState.value.controller.text = recurPeriodType.name;

    if (selectedRecurPeriodType == null) {
      selectedRecurPeriodType = recurPeriodType.obs;
      isFetchingService.value = false;
      return;
    }

    selectedRecurPeriodType!.value = recurPeriodType;
    isFetchingService.value = false;
  }

  void clear() {
    addServiceTextFields(isInitial: true);

    nameState.clear();
    verticalState.clear();
    dayOfYearState.clear();
    dayOfMonthState.clear();
    repeatTypeState.clear();
    descriptionState.clear();
    weekOfMonthState.clear();
    monthOfYearState.clear();
    monthOfQuarterState.clear();
    monthOfHalfYearlyState.clear();
    sitesState.clear();
    recurrenceFrequencyState.clear();
    recurrenceIntervalState.clear();
    recurPeriodState.clear();
    recurPeriodTypeState.clear();

    selectedVertical = null;

    selectedWeekDays.value = [];
    selectedSites.value = [];

    selectedRepeatType.value = RepeatType.once;
    selectedRecurMonthOfHalfYearly = null;
    selectedRecurMonthOfQuarter = null;
    selectedRecurMonthOfYear = null;
    selectedWeekOfMonth = null;
    selectedRecurrenceFrequency.value = RecurrenceFrequency.daily;
    selectedRecurPeriod = null;
    selectedRecurPeriodType = null;

    processTextfields.value = getProcessTextfieldsFromProcesses();

    isCreatingService.value = false;
    isUpdating.value = false;
    isActivatingOrDeactivating.value = false;
    isFetchingService.value = false;

    serviceTextfields.value = [];
    selectedServices.value = [];
    isInitializing.value = false;
    isAddingCompliantService.value = false;
    isRemovingCompliantService.value = false;
  }

  void onChangeProcessAssignTo(FilterUserData? user) {
    if (user == null) return;
    isFetchingService.value = true;
    processTextfields.value.assignToState.controller.text = user.name;
    processTextfields.value.assignTo = user;
    isFetchingService.value = false;
  }

  void onChangeProcessRecurrenceFrequency(String? id) {
    final RecurrenceFrequency? type = id.toRecurrenceFrequency;

    if (type == null) return;

    isFetchingService.value = true;
    processTextfields.value.recurrenceFrequencyState.controller.text =
        type.name;
    processTextfields.value.recurrenceFrequency = type;

    isFetchingService.value = false;
  }

  void onChangeProcessAssignType(String? id) {
    final ProcessAssignType? type = id.toProcessAssignType();

    if (type == null) return;

    isFetchingService.value = true;
    processTextfields.value.assignType = type;
    processTextfields.value.assignTypeState.controller.text = type.name;
    isFetchingService.value = false;

    if (type == ProcessAssignType.croBased &&
        processTextfields.value.croBasedAssignTo.isEmpty) {
      addCroBasedAssignedToForProcess();
    }
  }

  void addCroBasedAssignedToForProcess() {
    isFetchingService.value = true;
    processTextfields.value.croBasedAssignTo.add(
      CroBasedAssignToTextfield(
        croState: TextFieldState(),
        proState: TextFieldState(),
      ),
    );
    isFetchingService.value = false;
  }

  void onRemoveCroBasedAssignedToForProcess(int croIndex) {
    isFetchingService.value = true;
    processTextfields.value.croBasedAssignTo.removeAt(croIndex);
    isFetchingService.value = false;
  }

  void onSelectWeekDayInProcess(int id) {
    isFetchingService.value = true;
    if (processTextfields.value.daysOfWeek.any((e) => e == id)) {
      processTextfields.value.daysOfWeek.remove(id);
      isFetchingService.value = false;
      return;
    }

    processTextfields.value.daysOfWeek.add(id);
    isFetchingService.value = false;
  }

  ProcessRequest getProcessFromTextFields() {
    return ProcessRequest(
      name: nameState.text,
      assignType: processTextfields.value.assignType?.id,
      assignTo: processTextfields.value.assignType == ProcessAssignType.croBased
          ? null
          : processTextfields.value.assignTo?.id,
      croBasedAssignTo:
          processTextfields.value.assignType == ProcessAssignType.direct
              ? null
              : processTextfields.value.croBasedAssignTo
                  .map((e) => e.toCroBasedAssign())
                  .toList(),
      dueAt: RecurAt(
        type: processTextfields.value.recurrenceFrequency?.id,
        dayOfMonth: processTextfields
                    .value.recurrenceFrequency?.permissions.showDayOfMonth ==
                false
            ? null
            : int.tryParse(
                processTextfields.value.dayOfMonthState.controller.text),
        dayOfWeek: processTextfields.value.recurrenceFrequency?.permissions
                        .showDaysOfWeek ==
                    false ||
                processTextfields.value.daysOfWeek.isEmpty
            ? null
            : processTextfields.value.daysOfWeek,
        interval: processTextfields
                    .value.recurrenceFrequency?.permissions.showInterval ==
                false
            ? null
            : int.tryParse(
                processTextfields.value.intervalState.controller.text),
        weekOfMonth: processTextfields
                    .value.recurrenceFrequency?.permissions.showWeekOfMonth ==
                false
            ? null
            : processTextfields.value.weekOfMonth?.value,
        dayOfYear: processTextfields
                    .value.recurrenceFrequency?.permissions.showDayOfYear ==
                false
            ? null
            : int.tryParse(
                processTextfields.value.dayOfYearState.controller.text),
        monthOfYear: processTextfields
                    .value.recurrenceFrequency?.permissions.showMonthOfYear ==
                false
            ? null
            : processTextfields.value.monthOfYear?.value,
        monthOfQuarter: processTextfields.value.recurrenceFrequency?.permissions
                    .showMonthOfQuarter ==
                false
            ? null
            : processTextfields.value.monthOfQuarter?.value,
        monthOfHalfYearly: processTextfields.value.recurrenceFrequency
                    ?.permissions.showMonthOfHalfYearly ==
                false
            ? null
            : processTextfields.value.monthOfHalfYearly?.value,
      ),
    );
  }

  ProcessTextfields getProcessTextfieldsFromProcesses({Process? process}) {
    if (process == null) {
      return ProcessTextfields(
        daysOfWeek: [],
        croBasedAssignTo: [],
        dayState: TextFieldState(),
        assignToState: TextFieldState(),
        assignTypeState: TextFieldState(),
        processNameState: TextFieldState(),
        dayOfMonthState: TextFieldState(),
        dayOfYearState: TextFieldState(),
        intervalState: TextFieldState(),
        monthOfYearState: TextFieldState(),
        monthOfQuarterState: TextFieldState(),
        monthOfHalfYearlyState: TextFieldState(),
        weekOfMonthState: TextFieldState(),
        recurrenceFrequencyState: TextFieldState(),
      );
    }

    TextFieldState assignedTo = TextFieldState();
    assignedTo.controller.text = process.assignTo?.name?.fullName ?? '';
    FilterUserData? assignTo = process.assignTo == null
        ? null
        : FilterUserData.fromBaseUser(process.assignTo!);

    TextFieldState processNameState = TextFieldState();
    processNameState.controller.text = process.name ?? '';

    TextFieldState assignTypeState = TextFieldState();
    assignTypeState.controller.text =
        process.assignType.toProcessAssignType()?.name ?? '';
    ProcessAssignType? assignType = process.assignType.toProcessAssignType();

    TextFieldState dayOfMonth = TextFieldState();
    dayOfMonth.controller.text = process.dueAt?.dayOfMonth?.toString() ?? '';

    TextFieldState dayOfYear = TextFieldState();
    dayOfYear.controller.text = process.dueAt?.dayOfYear?.toString() ?? '';

    TextFieldState monthOfYear = TextFieldState();
    monthOfYear.controller.text = process.dueAt?.monthOfYear?.toString() ?? '';

    TextFieldState monthOfQuarter = TextFieldState();
    monthOfQuarter.controller.text =
        process.dueAt?.monthOfQuarter?.toString() ?? '';

    TextFieldState monthOfHalfYearly = TextFieldState();
    monthOfHalfYearly.controller.text =
        process.dueAt?.monthOfHalfYearly?.toString() ?? '';

    TextFieldState weekOfMonth = TextFieldState();
    weekOfMonth.controller.text = process.dueAt?.weekOfMonth?.toString() ?? '';

    TextFieldState interval = TextFieldState();
    interval.controller.text = process.dueAt?.interval?.toString() ?? '';

    TextFieldState recurrenceFrequencyState = TextFieldState();
    RecurrenceFrequency? recurrencType =
        process.dueAt?.type.toRecurrenceFrequency;
    recurrenceFrequencyState.controller.text = recurrencType?.name ?? '';

    TextFieldState dayState = TextFieldState();
    DateTime? date = process.dueAt?.day;
    dayState.controller.text = process.dueAt?.day.toDDMMMYYYYWithSpace ?? '';

    List<CroBasedAssignToTextfield> croBasedAssignTo =
        process.croBasedAssignTo?.map((e) {
              TextFieldState croState = TextFieldState();
              TextFieldState proState = TextFieldState();
              croState.controller.text = e.cro?.name.fullName ?? '';
              proState.controller.text = e.pro?.name.fullName ?? '';
              return CroBasedAssignToTextfield(
                croState: croState,
                proState: proState,
                cro: e.cro == null ? null : FilterUserData.fromBaseUser(e.cro!),
                pro: e.pro == null ? null : FilterUserData.fromBaseUser(e.pro!),
              );
            }).toList() ??
            [];

    return ProcessTextfields(
      assignToState: assignedTo,
      processNameState: processNameState,
      assignTypeState: assignTypeState,
      dayOfMonthState: dayOfMonth,
      dayOfYearState: dayOfYear,
      monthOfYearState: monthOfYear,
      monthOfQuarterState: monthOfQuarter,
      monthOfHalfYearlyState: monthOfHalfYearly,
      weekOfMonthState: weekOfMonth,
      intervalState: interval,
      recurrenceFrequencyState: recurrenceFrequencyState,
      croBasedAssignTo: croBasedAssignTo,
      daysOfWeek: process.dueAt?.dayOfWeek ?? [],
      dayState: dayState,
      day: date,
      assignTo: assignTo,
      assignType: assignType ?? ProcessAssignType.direct,
      dayOfMonth: process.dueAt?.dayOfMonth,
      dayOfYear: process.dueAt?.dayOfYear,
      monthOfHalfYearly: process.dueAt?.monthOfHalfYearly
          .toString()
          .toRecurMonthOfHalfYearly(),
      monthOfQuarter:
          process.dueAt?.monthOfQuarter.toString().toRecurMonthOfQuarter(),
      monthOfYear: process.dueAt?.monthOfYear.toString().toRecurMonthOfYear(),
      recurrenceFrequency: recurrencType ?? RecurrenceFrequency.daily,
      weekOfMonth: process.dueAt?.weekOfMonth.toString().toWeekOfMonth(),
    );
  }

  void onSelectWeekDay(int id) {
    isFetchingService.value = true;
    if (selectedWeekDays.any((e) => e == id)) {
      selectedWeekDays.remove(id);
      isFetchingService.value = false;
      return;
    }

    selectedWeekDays.add(id);
    isFetchingService.value = false;
  }

  void onChangedDayOfMonth(String value, {bool isProcess = false}) {
    int? day = int.tryParse(value);
    if (day == null || day > 31) {
      if (!isProcess) dayOfMonthState.clear();
      if (isProcess) {
        processTextfields.value.dayOfMonthState.controller.clear();
      }
      return;
    }

    if (!isProcess) dayOfMonthState.value.controller.text = value;
    if (isProcess) {
      processTextfields.value.dayOfMonthState.controller.text = value;
    }
  }

  void onChangedDayOfYear(String value, {bool isProcess = false}) {
    int? day = int.tryParse(value);
    if (day == null || day > 365) {
      if (!isProcess) dayOfYearState.clear();
      if (isProcess) {
        processTextfields.value.dayOfYearState.controller.clear();
      }
      return;
    }

    if (!isProcess) dayOfYearState.value.controller.text = value;
    if (isProcess) {
      processTextfields.value.dayOfYearState.controller.text = value;
    }
  }

  void onSelectProcessMonthOfHalfYearly(String? id) {
    RecurMonthOfHalfYearly? recurMonthOfHalfYearly =
        id.toRecurMonthOfHalfYearly();
    if (recurMonthOfHalfYearly == null) return;

    isFetchingService.value = true;
    processTextfields.value.monthOfHalfYearlyState.controller.text =
        recurMonthOfHalfYearly.name;
    processTextfields.value.monthOfHalfYearly = recurMonthOfHalfYearly;
    isFetchingService.value = false;
  }

  void onSelectProcessRecurMonthOfQuarter(String? id) {
    RecurMonthOfQuarter? recurMonthOfQuarter = id.toRecurMonthOfQuarter();
    if (recurMonthOfQuarter == null) return;

    isFetchingService.value = true;
    processTextfields.value.monthOfQuarterState.controller.text =
        recurMonthOfQuarter.name;
    processTextfields.value.monthOfQuarter = recurMonthOfQuarter;

    isFetchingService.value = false;
  }

  void onSelectProcessRecurMonthOfyear(String? id) {
    RecurMonthOfYear? recurMonthOfYear = id.toRecurMonthOfYear();
    if (recurMonthOfYear == null) return;

    isFetchingService.value = true;
    processTextfields.value.monthOfYearState.controller.text =
        recurMonthOfYear.name;
    processTextfields.value.monthOfYear = recurMonthOfYear;
    isFetchingService.value = false;
  }

  void onSelectCro(int croIndex, FilterUserData? user) {
    if (user == null) return;

    isFetchingService.value = true;
    processTextfields.value.croBasedAssignTo[croIndex].cro = user;
    processTextfields
        .value.croBasedAssignTo[croIndex].croState.controller.text = user.name;
    isFetchingService.value = false;
  }

  void onSelectPro(int croIndex, FilterUserData? user) {
    if (user == null) return;

    isFetchingService.value = true;
    processTextfields.value.croBasedAssignTo[croIndex].pro = user;
    processTextfields
        .value.croBasedAssignTo[croIndex].proState.controller.text = user.name;
    isFetchingService.value = false;
  }

  void approveService() async {
    if (service == null || isApproving.value) return;

    isApproving.value = true;

    final response = await _serviceUsecase.approveService(service!.value.id);

    if (response.status.isNotSuccess) {
      isApproving.value = false;
      return Get.context?.showError(response.message ?? '');
    }

    getServiceDetails();
    isApproving.value = false;
    return Get.context?.showSuccess(response.message ?? '');
  }

  bool get isRejectServiceValid {
    if (service == null || isRejecting.value) return false;

    if (selectedServiceForMigration == null) {
      serviceForMigrationState.error('Select service to Reject.');
      return false;
    }

    return true;
  }

  void rejectService() async {
    if (!isRejectServiceValid) return;

    isRejecting.value = true;

    final response = await _serviceUsecase.rejectService(
        service!.value.id, selectedServiceForMigration!.value.id);

    if (response.status.isNotSuccess) {
      isRejecting.value = false;
      return Get.context?.showError(response.message ?? '');
    }

    _eventService.addEvent(AppEvents.refreshServices);
    if (Get.isDialogOpen == true) Get.back();
    Get.back(id: _dashboardController.id);
    isRejecting.value = false;
    return Get.context?.showSuccess(response.message ?? '');
  }

  void onRejectService() {
    Get.dialog(const RejectServiceAlert()).whenComplete(clearRejectData);
  }

  void onSelectServiceForReject(Service? data) {
    if (data == null) return;

    if (selectedServiceForMigration == null) {
      selectedServiceForMigration = data.obs;
      return;
    }

    selectedServiceForMigration!.value = data;
  }

  void clearRejectData() {
    isApproving.value = false;
    isRejecting.value = false;
    selectedServiceForMigration = null;
    serviceForMigrationState.clear();
  }

  void onSelectSite(PasswordSite? site) {
    if (site == null) return;

    if (selectedSites.any((e) => e.id == site.id)) {
      selectedSites.removeWhere((e) => e.id == site.id);
    } else {
      selectedSites.add(site);
    }

    sitesState.clear();
  }

  void setServiceItem() {
    List<ServiceItem> list = [];
    for (var i = 0; i < serviceTextfields.length; i++) {
      list.add(
        ServiceItem(
          vertical: serviceTextfields[i].selectedVertical,
          service: serviceTextfields[i].selectedService,
          textfieldIndex: i,
        ),
      );
    }

    selectedServices.value = list;
  }

  void addToCompliantService() async {
    if (service == null || isAddingCompliantService.value) return;
    isAddingCompliantService.value = true;

    final textField = serviceTextfields.last;
    if (textField.selectedVertical == null) {
      isAddingCompliantService.value = false;
      return Get.context?.showError('Select vertical to add.');
    }
    if (textField.selectedService == null) {
      isAddingCompliantService.value = false;
      return Get.context?.showError('Select service to add.');
    }

    final response = await _serviceUsecase.addCompliantService(
      id: service!.value.id,
      service: textField.selectedService!.id,
    );
    isAddingCompliantService.value = false;

    if (response.status.isNotSuccess) {
      return Get.context?.showError(response.message ?? '');
    }

    setService(response.data);
    Get.context?.showSuccess(response.message ?? '');
  }

  void addServiceTextFields({bool isInitial = false}) {
    if (service != null && !isInitial) return addToCompliantService();

    setServiceItem();
    if (serviceTextfields.isNotEmpty) {
      serviceTextfields.last.verticalState.focusNode.requestFocus();
    }

    if (serviceTextfields.isNotEmpty &&
        serviceTextfields.last.selectedService == null) {
      return;
    }

    serviceTextfields.add(
      ServiceTextfields(
        serviceState: TextFieldState(),
        verticalState: TextFieldState(),
        serviceForState: TextFieldState(),
        serviceRemarkState: TextFieldState(),
      ),
    );
  }

  void removeCompliantService(String serviceId) async {
    if (isRemovingCompliantService.value) return;

    isRemovingCompliantService.value = true;

    final response = await _serviceUsecase.removeCompliantService(
      id: service!.value.id,
      service: serviceId,
    );
    isRemovingCompliantService.value = false;

    if (response.status.isNotSuccess) {
      return Get.context?.showError(response.message ?? '');
    }

    setService(response.data);
    Get.context?.showSuccess(response.message ?? '');
  }

  void onRemoveServiceTextField(Service? val, {bool isCreate = false}) {
    if (val != null && !isCreate) {
      return removeCompliantService(val.id);
    }

    if (serviceTextfields.isEmpty) return;

    int index =
        serviceTextfields.indexWhere((e) => e.selectedService?.id == val?.id);

    if (index == -1) return;

    serviceTextfields.removeAt(index);
    selectedServices.removeWhere((e) => e.textfieldIndex == index);

    if (serviceTextfields.isEmpty) addServiceTextFields(isInitial: true);
  }

  void removeVertical(int index) {
    isInitializing.value = true;
    serviceTextfields[index].selectedVertical = null;
    serviceTextfields[index].verticalState.controller.clear();
    isInitializing.value = false;
  }

  void removeService(int index) {
    isInitializing.value = true;
    serviceTextfields[index].selectedService = null;
    serviceTextfields[index].serviceState.controller.clear();
    isInitializing.value = false;
  }

  List<Service> getServicesFromTextfields() {
    List<Service> services = [];

    for (var service in serviceTextfields) {
      if (service.selectedService == null) continue;

      services.add(service.selectedService!);
    }

    return services;
  }

  List<ServiceTextfields> toServiceTextFields(List<Service> services) {
    List<ServiceTextfields> list = [];
    for (var service in services) {
      TextFieldState serviceState = TextFieldState()
        ..controller.text = service.name ?? '';
      TextFieldState verticalState = TextFieldState()
        ..controller.text = service.vertical?.name ?? '';

      list.add(
        ServiceTextfields(
          serviceState: serviceState,
          verticalState: verticalState,
          serviceForState: TextFieldState(),
          serviceRemarkState: TextFieldState(),
          selectedService: service,
          selectedVertical: service.vertical,
        ),
      );
    }

    return list;
  }

  void onServiceChange(Service? service, int index) {
    if (service == null) return;

    isInitializing.value = true;
    serviceTextfields[index].serviceState.controller.text = service.name ?? '';
    serviceTextfields[index].selectedService = service;
    isInitializing.value = false;
  }

  void onVerticalChange(Vertical? vertical, index) {
    if (vertical == null) return;

    isInitializing.value = true;
    _eventService.addEventWithData(
        AppEvents.getServicesOfVertical, {'vertical': vertical.id});
    serviceTextfields[index].verticalState.controller.text =
        vertical.name ?? '';
    serviceTextfields[index].selectedVertical = vertical;
    serviceTextfields[index].selectedService = null;
    serviceTextfields[index].serviceState.controller.clear();
    isInitializing.value = false;
  }
}
