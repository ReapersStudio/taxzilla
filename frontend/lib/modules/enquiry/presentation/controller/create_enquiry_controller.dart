import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/domain/usecases/auth/auth_usecase.dart';
import 'package:taxzilla_app/modules/client/presentation/pages/clients/widget/create_client_page.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/enquiry_service_item.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/multi_service.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/service_textfields.dart';
import 'package:taxzilla_app/modules/enquiry/domain/resources/create_enquiry_type.dart';
import 'package:taxzilla_app/modules/enquiry/domain/usecases/enquiries_usecase.dart';
import 'package:taxzilla_app/modules/external/presentation/pages/agents/widget/create_agent_page.dart';
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';
import 'package:taxzilla_app/modules/services/domain/entities/service.dart';
import 'package:taxzilla_app/modules/services/domain/entities/vertical.dart';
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

class CreateEnquiryController extends GetxController {
  final AuthUsecase _authUsecase;
  final EnquiriesUsecase _enquiriesUsecase;
  final DashboardController _dashboardController;
  final EventService _eventService;

  RxList<ServiceTextfields> serviceTextfields = <ServiceTextfields>[].obs;
  RxList<EnquiryServiceItem> selectedServices = <EnquiryServiceItem>[].obs;
  RxInt selectedServiceForEdit = 0.obs;
  RxBool isEdit = false.obs;

  Rx<TextFieldState> clientState = TextFieldState().obs;
  Rx<TextFieldState> agentState = TextFieldState().obs;
  Rx<TextFieldState> assignToState = TextFieldState().obs;
  Rx<TextFieldState> followUpState = TextFieldState().obs;
  Rx<TextFieldState> enquiredOnState = TextFieldState().obs;
  Rx<FilterUserData>? selectedClient;
  Rx<DateTime> followUpDateForCreate = DateTime.now().obs;
  Rx<DateTime> enquiredOn = DateTime.now().obs;
  Rx<FilterUserData>? assignTo;
  Rx<FilterUserData>? selectedAgent;

  Rx<CreateEnquiryType> createType = CreateEnquiryType.direct.obs;
  RxBool isCreatingEnquiry = false.obs;

  RxBool isInitializing = false.obs;

  RxString userId = ''.obs;

  CreateEnquiryController(
    this._authUsecase,
    this._enquiriesUsecase,
    this._dashboardController,
    this._eventService,
  );

  @override
  void onInit() {
    super.onInit();

    _eventService.listenEvent(AppEvents.enquiryClosed, () {
      clear();
    });

    getUserId();
    setUpInitialData();
    addServiceTextfields();
  }

  void setUpInitialData() {
    isInitializing.value = true;
    followUpDateForCreate.value = DateTime.now();
    followUpState.value.controller.text =
        '${followUpDateForCreate.value.toDDMMMYYYYWithSpace}, ${followUpDateForCreate.value.toHrMin12HrWithPeriod}';

    enquiredOn.value = DateTime.now();
    enquiredOnState.value.controller.text =
        '${enquiredOn.value.toDDMMMYYYYWithSpace}, ${enquiredOn.value.toHrMin12HrWithPeriod}';
    isInitializing.value = false;
  }

  void getUserId() async {
    final response = await _authUsecase.getUserId();
    if (response.data == null) return;

    userId.value = response.data!;
    onSelectAssignedTo(FilterUserData(id: response.data!, name: ''));
  }

  bool get _isCreateEnquiryValid {
    if (isCreatingEnquiry.value) return false;

    if (createType.value == CreateEnquiryType.agent) {
      if (selectedAgent == null) {
        agentState.error('Select Agent to create a new Enquiry');
        return false;
      }

      agentState.clearError();
    }

    if (selectedClient == null) {
      clientState.error(TrConstants.accountCannotBeEmpty.tr);
      return false;
    }
    clientState.clearError();

    if (serviceTextfields[0].selectedVertical == null) {
      serviceTextfields[0].verticalState.errorText =
          TrConstants.verticalCannotBeEmpty.tr;
      return false;
    }
    serviceTextfields[0].verticalState.errorText = null;

    if (serviceTextfields[0].selectedService == null) {
      serviceTextfields[0].serviceState.errorText =
          TrConstants.serviceCannotBeEmpty.tr;
      return false;
    }
    serviceTextfields[0].serviceState.errorText = null;

    if (assignTo == null) {
      assignToState.error('Select a Employee to assign Enquiry');
      return false;
    }
    assignToState.clearError();

    return true;
  }

  void createEnquiry() async {
    if (!_isCreateEnquiryValid) return;

    isCreatingEnquiry(true);

    final DataResponse response = await _enquiriesUsecase.createEnquiry(
      account: selectedClient!.value.id,
      services: getServicesFromTextfields(),
      assignedTo: assignTo!.value.id,
      followup: followUpDateForCreate.value,
      enquiredOn: enquiredOn.value,
      agent: createType.value == CreateEnquiryType.agent
          ? selectedAgent?.value.id
          : null,
    );

    handleResponse(response);
  }

  void handleResponse(DataResponse response, {String? title}) {
    if (response.status.isNotSuccess) {
      isCreatingEnquiry(false);
      return Get.context?.showError(title ?? (TrConstants.createEnquiry.tr),
          message: response.message ?? '');
    }

    Get.context?.showSuccess(response.message ?? '');
    _eventService.addEvent(AppEvents.enquiryCreated);
    clear();
  }

  void setService(Service service, int index) {
    isInitializing.value = true;
    serviceTextfields[index].serviceState.controller.text = service.name ?? '';
    serviceTextfields[index].selectedService = service;
    isInitializing.value = false;
  }

  void setVertical(Vertical vertical, int index) {
    isInitializing.value = true;
    serviceTextfields[index].serviceState.controller.text = vertical.name ?? '';
    serviceTextfields[index].selectedVertical = vertical;
    isInitializing.value = false;
  }

  void onClientChange(FilterUserData? account) {
    if (account == null) return;

    setClient(account);
    if (account.cro != null) {
      onSelectAssignedTo(account.cro!.toFilterUserData());
    }
  }

  void setClient(FilterUserData account) {
    isInitializing.value = true;
    clientState.value.controller.text = account.name;
    if (selectedClient != null) {
      selectedClient!.value = account;
      isInitializing.value = false;
      return;
    }

    selectedClient = account.obs;
    isInitializing.value = false;
  }

  void onServiceChange(Service? service, int index) {
    if (service == null) return;
    setService(service, index);
  }

  void onVerticalChange(Vertical? vertical, index) {
    if (vertical == null) return;

    setVertical(vertical, index);
    isInitializing.value = true;
    _eventService.addEventWithData(
        AppEvents.getServicesOfVertical, {'vertical': vertical.id});

    removeService(index);
    isInitializing.value = false;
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
          ?.whenComplete(() {
        _eventService.addEventWithData(AppEvents.getAccountsOfAgent, {
          'name': clientState.text,
          'agentId': createType.value == CreateEnquiryType.agent
              ? selectedAgent?.value.id
              : null
        });
      });
      return;
    }

    Get.dialog(
            CreateClientWithBasicDetailsDialog(agent: selectedAgent?.value.id),
            arguments: clientState.text)
        .whenComplete(() {
      _eventService.addEventWithData(AppEvents.getAccountsOfAgent, {
        'name': clientState.text,
        'agentId': createType.value == CreateEnquiryType.agent
            ? selectedAgent?.value.id
            : null
      });
    });
  }

  void onAddService(index) {
    Get.toNamed(AppRoutes.newService, id: _dashboardController.id, arguments: {
      'name': serviceTextfields[index].serviceState.controller.text,
      'vertical': serviceTextfields[index].selectedVertical,
    })?.whenComplete(() {
      _eventService.addEventWithData(AppEvents.getServicesOfVertical, {
        'name': serviceTextfields[index].serviceState.controller.text,
        'vertical': serviceTextfields[index].selectedVertical?.id
      });
    });
    return;
  }

  void clear({bool clearAll = true}) {
    serviceTextfields.value = [];
    addServiceTextfields();
    clientState.clear();
    agentState.clear();

    selectedAgent = null;
    selectedClient = null;
    isCreatingEnquiry.value = false;

    if (clearAll) {
      enquiredOn = DateTime.now().obs;
      followUpDateForCreate = DateTime.now().obs;
      createType.value = CreateEnquiryType.direct;

      followUpState.value.controller.text =
          '${followUpDateForCreate.value.toDDMMMYYYYWithSpace}, ${followUpDateForCreate.value.toHrMin12HrWithPeriod}';
      enquiredOnState.value.controller.text =
          '${enquiredOn.value.toDDMMMYYYYWithSpace}, ${enquiredOn.value.toHrMin12HrWithPeriod}';

      onSelectAssignedTo(FilterUserData(id: userId.value, name: ''));
    }
  }

  void selectFollowUpDateForCreate() async {
    DateTime? date = await getDateTime();

    if (date == null) return;

    followUpState.value.controller.text =
        '${date.toDDMMMYYYYWithSpace}, ${date.toHrMin12HrWithPeriod}';

    followUpDateForCreate.value = date;
  }

  void selectEnquiredOnForCreate() async {
    DateTime? date = await getDateTime(
        firstDate: AppConstants.firstDate, lastDate: DateTime.now());

    if (date == null) return;

    enquiredOnState.value.controller.text =
        '${date.toDDMMMYYYYWithSpace}, ${date.toHrMin12HrWithPeriod}';

    enquiredOn.value = date;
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
            hour: initialDate?.hour ?? 0,
            minute: initialDate?.minute ?? 0,
          ),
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

  void onSelectAssignedTo(FilterUserData? employee) {
    if (employee == null || employee.id.isEmpty) return;

    isInitializing.value = true;
    assignToState.value.controller.text = employee.name;

    if (assignTo == null) {
      assignTo = employee.obs;
      isInitializing.value = false;
      return;
    }

    assignTo!.value = employee;
    isInitializing.value = false;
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

    isInitializing.value = true;
    if (selectedAgent == null) {
      selectedAgent = agent.obs;
      isInitializing.value = false;
      return;
    }

    selectedAgent!.value = agent;
    isInitializing.value = false;
  }

  void onSelectCreateType(Set<CreateEnquiryType> value) {
    createType.value = value.first;
    clear(clearAll: false);
    _eventService.addEventWithData(AppEvents.getAccountsOfAgent, {});
  }

  void setServiceItem() {
    List<EnquiryServiceItem> list = [];
    for (var i = 0; i < serviceTextfields.length; i++) {
      list.add(
        EnquiryServiceItem(
          vertical: serviceTextfields[i].selectedVertical,
          service: serviceTextfields[i].selectedService,
          serviceFor: serviceTextfields[i].serviceForState.controller.text,
          serviceRemark:
              serviceTextfields[i].serviceRemarkState.controller.text,
          textfieldIndex: i,
        ),
      );
    }

    selectedServices.value = list;
  }

  void addServiceTextfields() {
    setServiceItem();
    isEdit.value = false;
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

  void onRemoveServiceTextField(int index) {
    serviceTextfields.removeAt(index);
    selectedServices.removeWhere((e) => e.textfieldIndex == index);
    if (serviceTextfields.isEmpty) addServiceTextfields();
  }

  void onEditServiceTextField(int index) {
    selectedServiceForEdit.value = index;
    isEdit.value = true;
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

  List<MultiService> getServicesFromTextfields() {
    List<MultiService> services = [];

    for (var service in serviceTextfields) {
      if (service.selectedService == null) continue;

      services.add(MultiService(
        service: service.selectedService!.id,
        serviceFor: service.serviceForState.controller.text,
        serviceRemark: service.serviceRemarkState.controller.text,
      ));
    }

    return services;
  }

  void clearAgent() async {
    selectedAgent = null;
    agentState.clear();
  }

  void clearClient() async {
    selectedClient = null;
    clientState.clear();
  }

  void clearEmployee() async {
    assignTo = null;
    assignToState.clear();
  }
}
