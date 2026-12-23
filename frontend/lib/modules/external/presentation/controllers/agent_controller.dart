import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/document/domain/resources/file_type.dart';
import 'package:taxzilla_app/modules/external/domain/usecases/agent/agent_usecase.dart';
import 'package:taxzilla_app/modules/external/presentation/pages/agent_detail/widget/agent_profile_dialog.dart';
import 'package:taxzilla_app/modules/home/domain/usecases/users_usecase.dart';
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/entities/user_data.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_const.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class AgentController extends GetxController {
  final AgentUsecase _agentUsecase;
  final UsersUsecase _usersUsecase;
  final DashboardController _dashboardController;
  final EventService _eventService;

  RxString id = ''.obs;
  Rx<UserData>? agent;
  RxBool isFetchingAgent = false.obs;
  RxBool isPermissionDenied = false.obs;

  Rx<TextFieldState> nameState = TextFieldState().obs;
  Rx<TextFieldState> genderState = TextFieldState().obs;
  Rx<TextFieldState> emailState = TextFieldState().obs;
  Rx<TextFieldState> mobileNumberState = TextFieldState().obs;
  Rx<TextFieldState> countryCodeState = TextFieldState().obs;
  RxBool isPrimary = true.obs;
  RxBool isWhatsApp = false.obs;

  RxBool isActivatingOrDeactivating = false.obs;

  RxBool isUpdatingBasicInfo = false.obs;
  RxBool isEditBasic = false.obs;
  RxBool isUpdatingContactInfo = false.obs;
  RxBool isEditContact = false.obs;

  Rx<PlatformFile>? selectedFile;
  RxBool isUpdatingProfile = false.obs;
  RxBool isProfileHovered = false.obs;

  RxBool isTransferring = false.obs;

  AgentController(
    this._agentUsecase,
    this._dashboardController,
    this._usersUsecase,
    this._eventService,
  );

  @override
  void onInit() {
    super.onInit();
    Uri currentRoute = Uri.parse(_dashboardController.currentRoute.toString());
    id.value = currentRoute.pathSegments.last;

    countryCodeState.value.controller.text = '91';

    getAgent();
  }

  void getAgent() async {
    if (isFetchingAgent.value) return;

    isFetchingAgent.value = true;

    final DataResponse<UserData> response =
        await _agentUsecase.getAgentDetailsById(id.value);

    if (response.status.isNotSuccess) {
      isFetchingAgent.value = false;
      isPermissionDenied.value = response.status.isPermissionDenied;
      if (isPermissionDenied.value) return;

      return Get.context?.showError('Agent', message: response.message);
    }

    isFetchingAgent.value = false;

    setAgent(response.data);
  }

  void setAgent(UserData? agent) {
    if (agent == null) return;

    nameState.value.controller.text = agent.user?.name?.fullName ?? '';
    onSelectGender(agent.user?.gender);
    emailState.value.controller.text = agent.user?.email ?? '';
    mobileNumberState.value.controller.text =
        agent.user?.contactNumber?.number?.toString() ?? '';
    countryCodeState.value.controller.text =
        agent.user?.contactNumber?.countryCode?.toString() ?? '91';
    isPrimary.value = agent.user?.contactNumber?.isPrimary ?? false;
    isWhatsApp.value = agent.user?.contactNumber?.isWhatsApp ?? false;

    if (this.agent == null) {
      this.agent = agent.obs;
      return;
    }
    this.agent!.value = agent;
  }

  bool get _isNameValid {
    if (nameState.text.isEmpty) {
      nameState.error(TrConstants.nameCannotBeEmpty.tr);
      return false;
    }
    nameState.clearError();

    return true;
  }

  bool get _isGenderValid {
    if (genderState.text.isEmpty) {
      genderState.error(TrConstants.genderCannotBeEmpty.tr);
      return false;
    }

    genderState.clearError();
    return true;
  }

  bool get _isEmailValid {
    if (emailState.text.isEmpty) {
      emailState.error(TrConstants.emailCannotBeEmpty.tr);
      return false;
    }

    if (!emailState.text.isEmail) {
      emailState.error(TrConstants.notValidEmail.tr);
      return false;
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

  void onCountryCodeChange(String? code) {
    isFetchingAgent.value = true;
    countryCodeState.value.controller.text = code ?? '';
    isFetchingAgent.value = false;
  }

  bool get _isCountryCodeValid {
    if (countryCodeState.text.isEmpty) {
      countryCodeState.error(TrConstants.countryCannotBeEmpty.tr);
      return false;
    }

    countryCodeState.clearError();
    return true;
  }

  bool get _isAgentBasicDetailValid => _isNameValid && _isGenderValid;

  bool get _isAgentContactDetailValid =>
      _isEmailValid && _isCountryCodeValid && _isPhoneNumberValid;

  void updateBasicInfo() async {
    if (agent == null || !_isAgentBasicDetailValid) return;

    if (isUpdatingBasicInfo.value) return;

    isUpdatingBasicInfo.value = true;

    final DataResponse response = await _usersUsecase.updateUserBasicDetails(
      id: agent!.value.id,
      gender: genderState.text,
      first: nameState.text,
    );

    handleResponse(response);
  }

  void updateContactInfo() async {
    if (agent == null || !_isAgentContactDetailValid) return;

    if (isUpdatingContactInfo.value) return;

    isUpdatingContactInfo.value = true;

    final DataResponse response = await _usersUsecase.updateUserContactInfo(
      id: agent!.value.id,
      email: emailState.text,
      countryCode: int.tryParse(countryCodeState.text) ?? 0,
      number: int.tryParse(mobileNumberState.text) ?? 0,
      isPrimary: isPrimary.value,
      isWhatsApp: isWhatsApp.value,
    );

    handleResponse(response);
  }

  void handleResponse(DataResponse response, {String? title}) {
    if (response.status.isNotSuccess) {
      isUpdatingBasicInfo.value = false;
      isUpdatingContactInfo.value = false;
      isActivatingOrDeactivating.value = false;
      return Get.context?.showError(title ?? (TrConstants.updateAgent.tr),
          message: response.message ?? '');
    }

    _eventService.addEvent(AppEvents.agentUpdated);
    Get.context?.showSuccess(response.message ?? '');
    clear();
    getAgent();
  }

  void onChangeIsPrimary(bool? value) {
    isPrimary.value = value ?? false;
  }

  void onChangeIsWhatsApp(bool? value) {
    isWhatsApp.value = value ?? false;
  }

  void onActivateDeactivate() async {
    if (agent == null) {
      return Get.context?.showError('Unable to find Agent');
    }

    if (isActivatingOrDeactivating.value) return;

    isActivatingOrDeactivating.value = true;

    final DataResponse response = agent!.value.isActive == true
        ? await _agentUsecase.deactivateAgent(agent!.value.id)
        : await _agentUsecase.activateAgent(agent!.value.id);

    handleResponse(response,
        title: agent!.value.isActive == true
            ? TrConstants.activateAgent.tr
            : TrConstants.deactivateAgent.tr);
  }

  void editBasic() {
    isEditBasic.toggle();

    if (!isEditBasic.value) return setAgent(agent?.value);
    if (isEditBasic.value) {
      isEditContact.value = false;
    }
  }

  void editContact() {
    isEditContact.toggle();
    if (!isEditContact.value) return setAgent(agent?.value);
    if (isEditContact.value) {
      isEditBasic.value = false;
    }
  }

  void onSelectGender(String? value) {
    genderState.value.controller.text = value ?? '';
  }

  void updateAgentProfilePicture() async {
    if (isUpdatingProfile.value) return;
    if (selectedFile == null) return;

    isUpdatingProfile.value = true;

    CustomFileType? fileType = selectedFile!.value.extension.toCustomFileType();

    if (fileType == null) {
      isUpdatingProfile.value = false;

      /// Alert box close.
      Get.back();
      return Get.context?.showError('Invalid file type');
    }

    final DataResponse response = await _usersUsecase.updateProfilePicture(
      fileName: selectedFile!.value.name,
      file: selectedFile!.value.bytes!,
      fileType: fileType,
      id: id.value,
    );

    /// Alert box close.
    if (Get.isDialogOpen == true) Get.back();

    if (response.status.isNotSuccess) {
      isUpdatingProfile.value = false;
      return Get.context?.showError(TrConstants.updateProfilePicture.tr,
          message: response.message ?? '');
    }

    getAgent();
    isUpdatingProfile.value = false;
    return Get.context?.showSuccess(response.message ?? '');
  }

  Future<void> pickProfileImage() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.image,
        withData: true,
      );

      if (result == null) return;

      setFile(result.files.single);

      /// 1 Mb = 1000000 bytes.
      result.files.single.size > 1000000
          ? Get.context?.showError(
              TrConstants.updateProfilePicture.tr,
              message: TrConstants.imageSizeShouldBeLessThenOneMb.tr,
            )
          : Get.dialog(const AgentProfileDialog()).whenComplete(() {
              isUpdatingProfile.value = false;
            });
    } on PlatformException catch (e) {
      Get.context?.showError(TrConstants.updateProfilePicture.tr,
          message: '${TrConstants.unsupportedOpertation.tr} ${e.toString}');
    } catch (e) {
      Get.context?.showError(TrConstants.updateProfilePicture.tr,
          message: e.toString());
    }
  }

  void setFile(PlatformFile? file) {
    if (file == null) return;

    if (selectedFile == null) {
      selectedFile = file.obs;
      return;
    }

    selectedFile!.value = file;
  }

  void onHoveredProfilePicture(bool value) {
    isProfileHovered.value = value;
  }

  void clear() {
    countryCodeState.value.controller.text = '91';
    nameState.clear();
    emailState.clear();
    mobileNumberState.clear();
    isUpdatingContactInfo.value = false;
    isUpdatingBasicInfo.value = false;
    isUpdatingProfile.value = false;
    isActivatingOrDeactivating.value = false;
    agent = null;
    isEditBasic.value = false;
    isEditContact.value = false;
  }

  void transferAccount() {}
}
