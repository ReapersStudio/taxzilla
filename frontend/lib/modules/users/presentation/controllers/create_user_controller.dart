import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/home/domain/repositories/users_repository.dart';
import 'package:taxzilla_app/modules/home/domain/usecases/create_user_usecase.dart';
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_const.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class CreateUserController extends GetxController {
  final UsersRepository _usersRepository;
  final DashboardController _dashboardController;
  final EventService _eventService;

  Rx<TextFieldState> nameState = TextFieldState().obs;
  Rx<TextFieldState> emailState = TextFieldState().obs;
  Rx<TextFieldState> mobileNumberState = TextFieldState().obs;
  Rx<TextFieldState> countryCodeState = TextFieldState().obs;
  Rx<TextFieldState> referredByState = TextFieldState().obs;
  Rx<FilterUserData>? referredBy;
  RxBool isWhatsApp = false.obs;
  RxBool isPrimary = true.obs;

  RxBool isCreatingUser = false.obs;

  RxBool isInitializing = false.obs;

  CreateUserController(
    this._usersRepository,
    this._eventService,
    this._dashboardController,
  );

  @override
  void onInit() {
    super.onInit();

    final args = Get.arguments;
    if (args.runtimeType == String) {
      setName(args);
    }

    countryCodeState.value.controller.text = '91';

    _eventService.listenEvent(AppEvents.clearCreateAgent, () {
      clear();
    });
  }

  bool get _isUserValid =>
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
    if (emailState.text.isNotEmpty && !emailState.text.isEmail) {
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
    isInitializing.value = true;
    countryCodeState.value.controller.text = code ?? '';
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

  void onChangeIsWhatsApp(bool? value) {
    isWhatsApp.value = value ?? false;
  }

  void onChangeIsPrimary(bool? value) {
    isPrimary.value = value ?? false;
  }

  void onSelectReferredBy(FilterUserData? user) {
    if (user == null) return;

    isInitializing.value = true;
    referredByState.value.controller.text = user.name;
    if (referredBy == null) {
      referredBy = user.obs;
      isInitializing.value = false;
      return;
    }

    referredBy!.value = user;
    isInitializing.value = false;
  }

  void clearReferredBy() {
    isInitializing.value = true;
    referredBy = null;
    referredByState.clear();
    isInitializing.value = false;
    _eventService.addEventWithData(AppEvents.getUsers, {});
  }

  void createUser() async {
    if (isCreatingUser.value || !_isUserValid) return;

    isCreatingUser.value = true;

    final DataResponse response = await CreateUserUsecase(
      _usersRepository,
      firstName: nameState.text,
      email: emailState.text.isEmpty ? null : emailState.text,
      countryCode: int.tryParse(countryCodeState.text) ?? 0,
      number: int.tryParse(mobileNumberState.text) ?? 0,
      isPrimary: isPrimary.value,
      isWhatsApp: isWhatsApp.value,
      referredBy: referredBy?.value.id,
    )();

    isCreatingUser.value = false;

    if (response.status.isNotSuccess) {
      return Get.context?.showError(response.message ?? '');
    }

    Get.context?.showSuccess(response.message ?? '');
    _eventService.addEvent(AppEvents.userCreated);
    closeDialog();
    clear();
  }

  void clear() {
    countryCodeState.value.controller.text = '91';
    nameState.clear();
    emailState.clear();
    mobileNumberState.clear();
    isWhatsApp.value = false;
    isCreatingUser.value = false;
  }

  void setName(String name) {
    nameState.value.controller.text = name;
  }

  void closeDialog() {
    if (Get.isDialogOpen == true) {
      Get.back();
      return clear();
    }
    Get.back(id: _dashboardController.id);
    clear();
  }
}
