import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/presentation/pages/clients/widget/create_client_page.dart';
import 'package:taxzilla_app/modules/enquiry/domain/entities/enquiry.dart';
import 'package:taxzilla_app/modules/enquiry/domain/entities/work_period.dart';
import 'package:taxzilla_app/modules/enquiry/domain/resources/enquiry_status.dart';
import 'package:taxzilla_app/modules/enquiry/domain/usecases/enquiries_usecase.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/pages/enquiry_detail/widgets/update_enquiry_status_reason_dialog.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/pages/enquiry_detail/widgets/update_follow_up_reason_dialog.dart';
import 'package:taxzilla_app/modules/external/presentation/pages/agents/widget/create_agent_page.dart';
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';
import 'package:taxzilla_app/modules/options/domain/entities/reason.dart';
import 'package:taxzilla_app/modules/options/domain/resources/reason_type.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/reasons_dropdown_controller.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/modules/services/domain/entities/service.dart';
import 'package:taxzilla_app/modules/services/domain/entities/vertical.dart';
import 'package:taxzilla_app/modules/services/domain/resources/repeat_type.dart';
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

class EnquiryController extends GetxController {
  final EnquiriesUsecase _enquiriesUsecase;
  final DashboardController _dashboardController;
  final ReasonsDropdownController _reasonsDropdownController;
  final EventService _eventService;

  RxString id = ''.obs;
  Rx<Enquiry>? enquiry;
  RxBool isFetchingEnquiry = false.obs;

  Rx<TextFieldState> serviceState = TextFieldState().obs;
  Rx<Service>? selectedService;

  Rx<TextFieldState> verticalState = TextFieldState().obs;
  Rx<Vertical>? selectedVertical;

  Rx<FilterUserData>? selectedEmployee;

  Rx<FilterUserData>? selectedClient;

  Rx<TextFieldState> agentState = TextFieldState().obs;
  Rx<FilterUserData>? selectedAgent;

  Rx<EnquiryStatus>? selectedEnquiryStatus;

  Rx<TextFieldState> reasonState = TextFieldState().obs;
  Rx<TextFieldState> reasonDropdownState = TextFieldState().obs;
  Rx<Reason>? selectedReason;

  Rx<TextFieldState> cancelledReasonState = TextFieldState().obs;

  Rx<TextFieldState> followupReasonState = TextFieldState().obs;
  Rx<TextFieldState> followupReasonDropdownState = TextFieldState().obs;
  Rx<Reason>? selectedFollowUpReason;

  Rx<DateTime> minimumFollowUpDate = (DateTime.now().add(2.days)).obs;

  Rx<TextFieldState> clientState = TextFieldState().obs;
  Rx<TextFieldState> enquiryStatusState = TextFieldState().obs;
  Rx<TextFieldState> assignedToState = TextFieldState().obs;
  Rx<TextFieldState> serviceForState = TextFieldState().obs;
  Rx<TextFieldState> followUpState = TextFieldState().obs;
  Rx<TextFieldState> enquiredOnState = TextFieldState().obs;
  Rx<TextFieldState> workPeriodState = TextFieldState().obs;
  Rx<TextFieldState> noteState = TextFieldState().obs;
  RxBool isUpdatingEnquiry = false.obs;

  RxBool isActivatingOrDeactivating = false.obs;
  RxBool isSavingNote = false.obs;
  RxBool showSaveNote = false.obs;
  RxBool isChangingEnquiryStatus = false.obs;
  RxBool isUpdatingFollowUpDate = false.obs;
  RxBool isAssigning = false.obs;

  Rx<DateTime>? followUpDate;
  Rx<DateTime>? enquiredOnDate;

  Rx<DateTime>? workPeriodEndAt;
  Rx<DateTime>? workPeriodStartAt;
  Rx<TextFieldState> workPeriodEndAtState = TextFieldState().obs;
  Rx<TextFieldState> workPeriodStartAtState = TextFieldState().obs;

  bool get showWorkPeriod =>
      selectedService?.value.repeatType.toRepeatType != RepeatType.once;

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  EnquiryController(
    this._enquiriesUsecase,
    this._dashboardController,
    this._eventService,
    this._reasonsDropdownController,
  );

  @override
  void onInit() {
    super.onInit();
    Uri currentRoute = Uri.parse(_dashboardController.currentRoute.toString());
    id.value = currentRoute.pathSegments.last;

    getEnquiry();
  }

  String get creatorName => enquiry?.value.createdBy?.name?.fullName ?? '';

  bool isValidObjectId(String id) {
    if (id.length != 24) return false;
    return RegExp(r'^[0-9a-fA-F]+$').hasMatch(id);
  }

  void onChangeSaveNote(String value) {
    showSaveNote.value = value.isNotEmpty;
  }

  void getEnquiry() async {
    if (!isValidObjectId(id.value)) return;

    if (isFetchingEnquiry.value) return;

    isFetchingEnquiry.value = true;

    final DataResponse<Enquiry> response =
        await _enquiriesUsecase.getEnquiryDetailsById(id.value);

    if (response.status.isNotSuccess) {
      isFetchingEnquiry.value = false;
      return Get.context
          ?.showError(TrConstants.enquiry.tr, message: response.message);
    }

    setEnquiry(response.data);
    isFetchingEnquiry.value = false;
  }

  void setEnquiry(Enquiry? data) {
    if (data == null) return;

    cancelledReasonState.value.controller.text = data.cancelReason ?? '';
    onEnquiryStatusChange(data.status, isInitialSetup: true);
    setFollowUpDate(data.followup);
    setEnquiredOnDate(data.enquiredOn);
    onVerticalChange(data.service?.vertical);
    onServiceChange(data.service);
    if (data.agent != null) {
      onSelectAgent(data.agent!.toFilterUserData());
    }

    setClient(data.account?.toFilterUserData());

    setAssignedTo(data.assignedTo?.toFilterUserData());

    setWorkPeriod(data.workPeriod);
    serviceForState.value.controller.text = data.serviceFor ?? '';

    if (enquiry == null) {
      enquiry = data.obs;
      return;
    }

    enquiry!.value = data;
  }

  void setWorkPeriod(WorkPeriod? workPeriod) {
    if (workPeriod == null) return;

    workPeriodState.value.controller.text =
        '${workPeriod.startAt.toDDMMMYYYYWithSpace} - ${workPeriod.endAt.toDDMMMYYYYWithSpace}';

    setWorkPeriodStartAt(workPeriod.startAt);
    setWorkPeriodEndAt(workPeriod.endAt);
  }

  bool get _isCreateEnquiryValid {
    if (isUpdatingEnquiry.value) return false;

    if (selectedClient == null) {
      clientState.error(TrConstants.accountCannotBeEmpty.tr);
      return false;
    }
    clientState.clearError();

    if (selectedService == null) {
      serviceState.error(TrConstants.serviceCannotBeEmpty.tr);
      return false;
    }
    serviceState.clearError();

    return true;
  }

  void updateEnquiry() async {
    if (enquiry == null || !_isCreateEnquiryValid) return;

    isUpdatingEnquiry(true);

    final DataResponse response = await _enquiriesUsecase.updateEnquiry(
      id: enquiry!.value.id,
      account: selectedClient!.value.id,
      service: selectedService!.value.id,
      serviceFor: serviceForState.text.trim().isEmpty
          ? null
          : serviceForState.text.trim(),
      endAt: workPeriodEndAt?.value,
      startAt: workPeriodStartAt?.value,
    );

    handleResponse(response);
  }

  void handleResponse(DataResponse response, {String? title}) {
    if (response.status.isNotSuccess) {
      isUpdatingEnquiry(false);
      isUpdatingFollowUpDate.value = false;
      isActivatingOrDeactivating(false);
      return Get.context?.showError(title ?? (TrConstants.updateEnquiry.tr),
          message: response.message ?? '');
    }

    Get.context?.showSuccess(response.message ?? '');
    clear();
    getEnquiry();
    _eventService.addEvent(AppEvents.refreshEnquiries);
  }

  void onActivateDeactivate() async {
    if (enquiry == null) return;

    if (isActivatingOrDeactivating.value) return;

    isActivatingOrDeactivating.value = true;

    final DataResponse response = enquiry!.value.isActive == true
        ? await _enquiriesUsecase.deactivateEnquiry(enquiry!.value.id)
        : await _enquiriesUsecase.activateEnquiry(enquiry!.value.id);

    handleResponse(response,
        title: enquiry!.value.isActive == true
            ? TrConstants.deactivateCountry.tr
            : TrConstants.activateCountry.tr);
  }

  void onVerticalChange(Vertical? vertical) {
    if (vertical == null) return;

    setVertical(vertical);
    _eventService.addEventWithData(
        AppEvents.getServicesOfVertical, {'vertical': vertical.id});
    selectedService = null;
    serviceState.clear();
  }

  void setVertical(Vertical? vertical) {
    if (vertical == null) return;

    isFetchingEnquiry.value = true;
    verticalState.value.controller.text = vertical.name ?? '';

    if (selectedVertical != null) {
      selectedVertical!.value = vertical;
      isFetchingEnquiry.value = false;
      return;
    }

    selectedVertical = vertical.obs;
    isFetchingEnquiry.value = false;
  }

  void clearVertical() async {
    selectedVertical = null;
    verticalState.clear();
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

  void onServiceChange(Service? service) {
    if (service == null) return;

    isFetchingEnquiry.value = true;
    serviceState.value.controller.text = service.name ?? '';
    if (selectedService != null) {
      selectedService!.value = service;
      isFetchingEnquiry.value = false;
      return;
    }

    selectedService = service.obs;
    isFetchingEnquiry.value = false;
  }

  void clearService() async {
    selectedService = null;
    serviceState.clear();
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

  void onSelectAgent(FilterUserData? agent) async {
    if (agent == null) return;

    setAgent(agent);
    _eventService
        .addEventWithData(AppEvents.getAccountsOfAgent, {'agentId': agent.id});
  }

  void setAgent(FilterUserData agent) {
    selectedClient = null;
    clientState.clear();

    isFetchingEnquiry.value = true;

    agentState.value.controller.text = agent.name;

    if (selectedAgent == null) {
      selectedAgent = agent.obs;
      isFetchingEnquiry.value = false;
      return;
    }

    selectedAgent!.value = agent;
    isFetchingEnquiry.value = false;
  }

  void clearAgent() async {
    selectedAgent = null;
    agentState.clear();
  }

  void onAddClient() {
    if (Get.context?.isMobile ?? false) {
      Get.toNamed(AppRoutes.createClientBasics,
              id: _dashboardController.id, arguments: clientState.text)
          ?.whenComplete(() {
        _eventService.addEventWithData(AppEvents.getAccountsOfAgent,
            {'name': clientState.text, 'agentId': selectedAgent?.value.id});
      });
      return;
    }

    Get.dialog(
            CreateClientWithBasicDetailsDialog(agent: selectedAgent?.value.id),
            arguments: clientState.text)
        .whenComplete(() {
      _eventService.addEventWithData(AppEvents.getAccountsOfAgent,
          {'name': clientState.text, 'agentId': selectedAgent?.value.id});
    });
  }

  void setClient(FilterUserData? client) {
    if (client == null) {
      selectedClient = null;
      return;
    }

    isFetchingEnquiry.value = true;
    clientState.value.controller.text = client.name;

    if (selectedClient != null) {
      isFetchingEnquiry.value = false;
      selectedClient!.value = client;
      return;
    }

    selectedClient = client.obs;
    isFetchingEnquiry.value = false;
  }

  void clearClient() async {
    selectedClient = null;
    clientState.clear();
  }

  void onClientChange(FilterUserData? client) {
    setClient(client);
  }

  void onEnquiryStatusChange(String? id, {bool isInitialSetup = false}) {
    EnquiryStatus? status = id.toEnquiryStatus;
    if (status == null || status == selectedEnquiryStatus?.value) return;

    isFetchingEnquiry.value = true;
    enquiryStatusState.value.controller.text = status.name;

    if (selectedEnquiryStatus == null) {
      selectedEnquiryStatus = status == EnquiryStatus.overdue
          ? EnquiryStatus.pending.obs
          : status.obs;
      isFetchingEnquiry.value = false;
      if (!isInitialSetup) changeEnquiryStatus(status);
      return;
    }

    selectedEnquiryStatus!.value =
        status == EnquiryStatus.overdue ? EnquiryStatus.pending : status;
    isFetchingEnquiry.value = false;

    if (!isInitialSetup) changeEnquiryStatus(status);
  }

  void saveNote() async {
    if (isSavingNote.value) return;
    if (noteState.text.isEmpty) {
      noteState.error(TrConstants.noteCannotBeEmpty.tr);
      return;
    }
    noteState.clearError();

    isSavingNote.value = true;

    final DataResponse response = await _enquiriesUsecase.addNote(
        id: enquiry!.value.id, note: noteState.text);

    if (response.status.isNotSuccess) {
      isSavingNote.value = false;
      Get.context?.showError(TrConstants.addNote.tr, message: response.message);
      return;
    }

    isSavingNote.value = false;
    Get.context?.showSuccess(response.message);
    noteState.clear();
    showSaveNote.value = false;
    getEnquiry();
    _eventService.addEvent(AppEvents.refreshEnquiries);
  }

  bool get _isReasonValid {
    if (selectedReason == null) {
      reasonDropdownState.error(TrConstants.reasonCannotBeEmpty.tr);
      return false;
    }
    reasonDropdownState.clearError();

    if (selectedReason?.value.reason == 'Other' && reasonState.text.isEmpty) {
      reasonState.error(TrConstants.reasonCannotBeEmpty.tr);
      return false;
    }

    reasonState.clearError();
    return true;
  }

  void onSelectEnquiryStatus(String? statusId) async {
    EnquiryStatus? status = statusId.toEnquiryStatus;

    if (status == null) return;

    if (status == EnquiryStatus.overdue) {
      return Get.context
          ?.showError('You cannot change Enquiry status to Overdue');
    }

    if (status == EnquiryStatus.ongoing) return changeEnquiryToOngoing();

    if (status == EnquiryStatus.pending) return changeEnquiryStatus(status);

    await _reasonsDropdownController.getReasons(
        type: ReasonType.enquiryCancelled);

    Get.dialog(UpdateEnquiryStatusReasonDialog(
      statusId: statusId,
    ));
  }

  void changeEnquiryToOngoing() async {
    Service? service = enquiry?.value.service;
    if (service == null) {
      return onEnquiryStatusChange(enquiry?.value.status, isInitialSetup: true);
    }

    if (service.repeatType.toRepeatType != RepeatType.once) {
      final startAt =
          await selectDate(workPeriodStartAt?.value, 'Work Start At');
      if (startAt == null) {
        return onEnquiryStatusChange(enquiry?.value.status,
            isInitialSetup: true);
      }
      setWorkPeriodStartAt(startAt);

      final endAt = await selectDate(workPeriodEndAt?.value, 'Work End At');
      if (endAt == null) {
        return onEnquiryStatusChange(enquiry?.value.status,
            isInitialSetup: true);
      }
      setWorkPeriodEndAt(endAt);

      return changeEnquiryStatus(EnquiryStatus.ongoing, needWorkPeriod: true);
    }
    return changeEnquiryStatus(EnquiryStatus.ongoing);
  }

  void changeEnquiryStatus(EnquiryStatus status,
      {bool needWorkPeriod = false}) async {
    if (enquiry == null) return;
    if (status == enquiry!.value.status.toEnquiryStatus) return;

    if (isChangingEnquiryStatus.value ||
        (status.needReason ? !_isReasonValid : false)) {
      return;
    }

    if (needWorkPeriod &&
        (workPeriodEndAt == null || workPeriodStartAt == null)) {
      return;
    }

    isChangingEnquiryStatus.value = true;

    final DataResponse response = await _enquiriesUsecase.changeStatus(
      id: enquiry!.value.id,
      status: status.id,
      reason: status.needReason ? reasonState.text : null,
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
    closeReasonDialog();
    getEnquiry();
    _eventService.addEvent(AppEvents.refreshEnquiries);
  }

  void onSelectEnquiryReason(Reason? reason) {
    if (reason == null) {
      Get.context?.showError('Unable to find the Reason');
      return;
    }

    isFetchingEnquiry.value = true;
    reasonDropdownState.value.controller.text = reason.reason ?? '';
    if (selectedReason == null) {
      selectedReason = reason.obs;
      isFetchingEnquiry.value = false;

      return;
    }

    selectedReason!.value = reason;
    isFetchingEnquiry.value = false;
  }

  void onSelectFollowUpReason(Reason? reason) {
    if (reason == null) {
      Get.context?.showError('Unable to find the Reason');
      return;
    }

    isFetchingEnquiry.value = true;
    followupReasonDropdownState.value.controller.text = reason.reason ?? '';
    if (selectedFollowUpReason == null) {
      selectedFollowUpReason = reason.obs;
      isFetchingEnquiry.value = false;

      return;
    }

    selectedFollowUpReason!.value = reason;
    isFetchingEnquiry.value = false;
  }

  DateTime? getInitialTime(DateTime? date) {
    if (date == null) return minimumFollowUpDate.value;

    final diff = date.difference(minimumFollowUpDate.value);

    if (diff.inDays < 0) return minimumFollowUpDate.value;

    return date;
  }

  void selectFollowUpDate() async {
    if (Get.context == null) return;
    final date = await getDateTime(
      lastDate: AppConstants.lastDate,
      firstDate: minimumFollowUpDate.value,
      initialDate: getInitialTime(followUpDate?.value),
    );

    if (date == null) return;

    await _reasonsDropdownController.getReasons(
        type: ReasonType.enquiryFollowup);

    Get.dialog(UpdateFollowUpReasonDialog(date: date));
  }

  void selectEnquiredOnDate() async {
    if (Get.context == null) return;
    final date = await getDateTime(
      firstDate: AppConstants.firstDate,
      lastDate: enquiredOnDate?.value ?? DateTime.now(),
      initialDate: enquiredOnDate?.value ?? DateTime.now(),
    );

    if (date == null) return;

    updateEnquiredOnDate(date);
    setEnquiredOnDate(date);
  }

  void updateEnquiredOnDate(DateTime date) async {
    if (enquiry == null || isUpdatingFollowUpDate.value) return;

    isUpdatingFollowUpDate.value = true;

    final response = await _enquiriesUsecase.updateEnquiry(
      id: enquiry!.value.id,
      account: enquiry!.value.account!.id,
      service: enquiry!.value.service!.id,
      enquiredOn: date,
    );

    handleResponse(response);
  }

  Future<DateTime?> getDateTime(
      {DateTime? lastDate, DateTime? firstDate, DateTime? initialDate}) async {
    if (Get.context == null) return null;
    final DateTime? date = await showDatePicker(
      context: Get.context!,
      lastDate: lastDate ?? AppConstants.lastDate,
      firstDate: firstDate ?? initialDate ?? DateTime.now(),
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

  void setFollowUpDate(DateTime? date) {
    if (date == null) return;

    followUpState.value.controller.text =
        '${date.toDDMMMYYYYWithSpace}, ${date.toHrMin12HrWithPeriod}';

    if (followUpDate == null) {
      followUpDate = date.obs;
      return;
    }

    followUpDate!.value = date;
  }

  void setEnquiredOnDate(DateTime? date) {
    if (date == null) return;

    enquiredOnState.value.controller.text =
        '${date.toDDMMMYYYYWithSpace}, ${date.toHrMin12HrWithPeriod}';

    if (enquiredOnDate == null) {
      enquiredOnDate = date.obs;
      return;
    }

    enquiredOnDate!.value = date;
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

  void updateFollowUpDate(DateTime? date) async {
    if (date == null ||
        isUpdatingFollowUpDate.value ||
        !_isFollowUpReasonValid) {
      return;
    }

    isUpdatingFollowUpDate.value = true;

    final DataResponse response = await _enquiriesUsecase.updateFollowUpDate(
      id: enquiry!.value.id,
      followup: date,
      reason: selectedFollowUpReason?.value.reason == 'Other'
          ? followupReasonState.text
          : selectedFollowUpReason?.value.reason ?? '',
    );

    if (response.status.isNotSuccess) {
      isUpdatingFollowUpDate.value = false;
      return Get.context
          ?.showError(TrConstants.followUpDate.tr, message: response.message);
    }

    isUpdatingFollowUpDate.value = false;
    Get.context?.showSuccess(response.message);
    closeReasonDialog();
    getEnquiry();
    _eventService.addEvent(AppEvents.refreshEnquiries);
  }

  Future<DateTime?> selectDate(DateTime? initialDate, String title) async {
    if (Get.context == null) return null;
    return await showDatePicker(
      context: Get.context!,
      lastDate: AppConstants.lastDate,
      firstDate: initialDate ?? DateTime.now(),
      helpText: title,
      initialDate: initialDate ?? DateTime.now(),
    );
  }

  void setWorkPeriodEndAt(DateTime? selectedDate) {
    if (selectedDate == null) return;

    workPeriodEndAtState.value.controller.text =
        selectedDate.toDDMMMYYYYWithSpace;

    if (workPeriodEndAt == null) {
      workPeriodEndAt = selectedDate.obs;
      return;
    }

    workPeriodEndAt!.value = selectedDate;
  }

  void setWorkPeriodStartAt(DateTime? selectedDate) {
    if (selectedDate == null) return;

    workPeriodStartAtState.value.controller.text =
        selectedDate.toDDMMMYYYYWithSpace;

    if (workPeriodStartAt == null) {
      workPeriodStartAt = selectedDate.obs;
      return;
    }

    workPeriodStartAt!.value = selectedDate;
  }

  void clearEmployee() async {
    selectedEmployee = null;
    assignedToState.clear();
  }

  void onSelectEmployee(FilterUserData? employee) {
    if (employee == null) return;

    setAssignedTo(employee);
    assignToEmployee();
  }

  void setAssignedTo(FilterUserData? employee) {
    if (employee == null) return;

    isFetchingEnquiry.value = false;
    assignedToState.value.controller.text = employee.name;
    if (selectedEmployee == null) {
      selectedEmployee = employee.obs;
      isFetchingEnquiry.value = false;
      return;
    }

    selectedEmployee!.value = employee;
    isFetchingEnquiry.value = false;
  }

  void assignToEmployee() async {
    if (enquiry == null || selectedEmployee == null || isAssigning.value) {
      return;
    }

    isAssigning.value = true;

    final DataResponse response = await _enquiriesUsecase.assignEmployee(
        enquiry!.value.id, selectedEmployee!.value.id);

    if (response.status.isNotSuccess) {
      isAssigning.value = false;
      return Get.context
          ?.showError(TrConstants.assignedTo.tr, message: response.message);
    }
    isAssigning.value = false;
    Get.context?.showSuccess(response.message);
    getEnquiry();
    _eventService.addEvent(AppEvents.refreshEnquiries);
  }

  void clear() {
    clientState.clear();
    serviceState.clear();
    serviceForState.clear();
    isFetchingEnquiry.value = false;
    isUpdatingEnquiry.value = false;
    isUpdatingFollowUpDate.value = false;
    isActivatingOrDeactivating.value = false;
    selectedClient = null;
    selectedService = null;
  }

  void closeReasonDialog() {
    if (Get.isDialogOpen == true) {
      reasonState.clear();
      isUpdatingFollowUpDate.value = false;
      isChangingEnquiryStatus.value = false;
      onEnquiryStatusChange(enquiry?.value.status, isInitialSetup: true);
      Get.back();
    }
  }

  void selectWorkPeriod() async {
    final startAt = await selectDate(workPeriodStartAt?.value, 'Work Start At');
    if (startAt == null) return;
    setWorkPeriodStartAt(startAt);

    final endAt = await selectDate(workPeriodEndAt?.value, 'Work End At');
    if (endAt == null) return;
    setWorkPeriodEndAt(endAt);

    workPeriodState.value.controller.text =
        '${workPeriodStartAt?.value.toDDMMMYYYYWithSpace} - ${workPeriodEndAt?.value.toDDMMMYYYYWithSpace}';
  }
}
