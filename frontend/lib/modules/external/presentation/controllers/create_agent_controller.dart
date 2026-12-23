import 'package:flutter/material.dart' hide State;
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/external/domain/usecases/agent/agent_usecase.dart';
import 'package:taxzilla_app/modules/external/presentation/pages/agents/widget/existing_agents_dialog.dart';
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/entities/user.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_const.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class CreateAgentController extends GetxController {
  final AgentUsecase _agentUsecase;
  final DashboardController _dashboardController;
  final EventService _eventService;

  Rx<TextFieldState> nameState = TextFieldState().obs;
  Rx<TextFieldState> emailState = TextFieldState().obs;
  Rx<TextFieldState> mobileNumberState = TextFieldState().obs;
  Rx<TextFieldState> countryCodeState = TextFieldState().obs;
  RxBool isPrimary = true.obs;
  RxBool isWhatsApp = false.obs;

  RxBool isCreatingAgent = false.obs;
  RxString creatingAgentError = ''.obs;

  Rx<User>? selectedUserForCreateAgent;

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  RxBool isCreateAgentFromDropdown = false.obs;

  RxBool isInitializing = false.obs;

  CreateAgentController(
    this._agentUsecase,
    this._dashboardController,
    this._eventService,
  );

  @override
  void onInit() {
    super.onInit();

    countryCodeState.value.controller.text = '91';

    final args = Get.arguments;
    if (args.runtimeType == String) {
      setName(args);
    }

    _eventService.listenEvent(AppEvents.clearCreateAgent, () {
      clear();
    });
  }

  bool get _isAgentValid =>
      _isNameValid &&
      _isEmailValid &&
      _isCountryCodeValid &&
      _isPhoneNumberValid;

  bool get _isNameValid {
    if (nameState.text.isEmpty) {
      nameState.error(TrConstants.nameCannotBeEmpty.tr);
      return false;
    }
    nameState.clearError();

    return true;
  }

  bool get _isEmailValid {
    if (emailState.text.isNotEmpty) {
      if (!emailState.text.isEmail) {
        emailState.error(TrConstants.notValidEmail.tr);
        return false;
      }
    }

    emailState.clearError();
    return true;
  }

  bool get _isPhoneNumberValid {
    if (mobileNumberState.text.isEmpty) {
      mobileNumberState.error(TrConstants.phoneNumberCannotBeEmpty.tr);
      return false;
    }

    if (mobileNumberState.text.length < AppConstants.minPhoneNumberLength) {
      mobileNumberState.error(TrConstants.phoneNumberMustBe.tr);
      return false;
    }

    mobileNumberState.clearError();
    return true;
  }

  void onCountryCodeChange(code) {
    isInitializing.value = true;
    countryCodeState.value.controller.text = code;
    isInitializing.value = false;
  }

  bool get _isCountryCodeValid {
    if (countryCodeState.text.isEmpty) {
      countryCodeState.error(TrConstants.countryCannotBeEmpty.tr);
      return false;
    }

    countryCodeState.clearError();
    return true;
  }

  void createAgent() async {
    if (isCreatingAgent.value || !_isAgentValid) return;

    isCreatingAgent.value = true;

    final DataResponse response = await _agentUsecase.createAgent(
      firstName: nameState.text,
      email: emailState.text,
      countryCode: int.tryParse(countryCodeState.text) ?? 0,
      number: int.tryParse(mobileNumberState.text) ?? 0,
      isPrimary: true,
      isWhatsApp: isWhatsApp.value,
    );

    if (response.status.isNotSuccess) {
      if (response.status.isConflict) {
        if (response.data is List) {
          final data =
              (response.data as List).map((e) => User.fromJson(e)).toList();

          isCreatingAgent.value = false;
          selectUserForCreateAgent(data[0]);
          return Get.dialog(ExistingAgentsDialog(
            error: response.message,
            users: data,
          )).whenComplete(() {
            _eventService.addEvent(AppEvents.agentCreated);
            selectedUserForCreateAgent = null;
            isCreatingAgent.value = false;
          });
        }
      }

      isCreatingAgent.value = false;
      return Get.context
          ?.showError('Create Agent', message: response.message ?? '');
    }

    Get.context?.showSuccess(response.message ?? '');
    _eventService.addEvent(AppEvents.agentCreated);
    closeDialog();
    clear();
    isCreatingAgent.value = false;
  }

  void selectUserForCreateAgent(User user) {
    if (selectedUserForCreateAgent == null) {
      selectedUserForCreateAgent = user.obs;
      return;
    }

    selectedUserForCreateAgent!.value = user;
  }

  void createAgentForUser() async {
    if (selectedUserForCreateAgent == null) return;

    isCreatingAgent.value = true;

    final DataResponse response = await _agentUsecase
        .createAgentForUser(selectedUserForCreateAgent!.value.id);

    if (response.status.isNotSuccess) {
      isCreatingAgent.value = false;
      creatingAgentError.value = response.message;
      return;
    }

    Get.context?.showSuccess(response.message ?? '');

    closeDialog();
    clear();
    _eventService.addEvent(AppEvents.agentCreated);
    isCreatingAgent.value = false;
  }

  void clearError() {
    creatingAgentError.value = '';
  }

  void closeDialog() {
    if (Get.isDialogOpen == true) {
      Get.back();
      return clear();
    }

    if (isCreateAgentFromDropdown.value) Get.back(id: _dashboardController.id);
    clear();
  }

  void handleResponse(DataResponse response, {String? title}) {
    if (response.status.isNotSuccess) {
      isCreatingAgent(false);
      return Get.context?.showError(title ?? TrConstants.createAgent.tr,
          message: response.message ?? '');
    }

    Get.context?.showSuccess(response.message ?? '');
    clear();
    _eventService.addEvent(AppEvents.agentCreated);
  }

  void onChangeIsPrimary(bool? value) {
    isPrimary.value = value ?? false;
  }

  void onChangeIsWhatsApp(bool? value) {
    isWhatsApp.value = value ?? false;
  }

  void clear() {
    countryCodeState.value.controller.text = '91';
    nameState.clear();
    emailState.clear();
    mobileNumberState.clear();
    isCreatingAgent.value = false;
    isCreateAgentFromDropdown.value = false;
  }

  void setName(String text) {
    nameState.value.controller.text = text;
    isCreateAgentFromDropdown.value = true;
  }
}
