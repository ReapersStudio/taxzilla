import 'package:extension_kit/extension_kit.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/domain/resource/enum/account_type.dart';
import 'package:taxzilla_app/modules/client/domain/usecases/account/accounts_usecase.dart';
import 'package:taxzilla_app/modules/client/domain/usecases/clients_usecase.dart';
import 'package:taxzilla_app/modules/client/presentation/pages/clients/widget/existing_clients_dialog.dart';
import 'package:taxzilla_app/modules/enquiry/domain/resources/create_enquiry_type.dart';
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/modules/users/presentation/create_user_page.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/domain/entities/user.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_const.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_routes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class CreateClientController extends GetxController {
  final ClientsUsecase _clientUsecase;
  final AccountsUsecase _accountsUsecase;
  final DashboardController _dashboardController;
  final EventService _eventService;

  Rx<TextFieldState> croState = TextFieldState().obs;
  Rx<FilterUserData>? cro;

  Rx<TextFieldState> nameState = TextFieldState().obs;
  Rx<TextFieldState> middleNameState = TextFieldState().obs;
  Rx<TextFieldState> lastNameState = TextFieldState().obs;
  Rx<TextFieldState> emailState = TextFieldState().obs;
  Rx<TextFieldState> businessNameState = TextFieldState().obs;
  Rx<TextFieldState> referredByState = TextFieldState().obs;
  Rx<FilterUserData>? referredBy;
  Rx<TextFieldState> accountTypeState = TextFieldState().obs;
  Rx<TextFieldState> mobileNumberState = TextFieldState().obs;
  Rx<TextFieldState> countryCodeState = TextFieldState().obs;
  RxBool isWhatsApp = false.obs;
  Rx<TextFieldState> agentState = TextFieldState().obs;
  Rx<FilterUserData>? agent;

  RxBool isCreatingClient = false.obs;

  Rx<FilterUserData>? selectedExistingClient;
  Rx<TextFieldState> existingClientState = TextFieldState().obs;
  RxBool isCreateForExistingClient = false.obs;

  Rx<User>? selectedUserForCreateClient;
  RxBool isConflict = false.obs;

  RxBool isCreateClientFromDropdown = false.obs;

  Rx<AccountType> selectedAccountType = AccountType.business.obs;
  Rx<CreateEnquiryType> createType = CreateEnquiryType.direct.obs;

  RxBool isInitializing = false.obs;

  CreateClientController(
    this._clientUsecase,
    this._accountsUsecase,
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

  bool get _isClientValid =>
      _isNameValid &&
      _isEmailValid &&
      _isBusinessNameValid &&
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

  bool get _isBusinessNameValid {
    if (selectedAccountType.value == AccountType.individual) {
      return true;
    }

    if (businessNameState.text.isEmpty) {
      businessNameState.error(TrConstants.businessNameCannotBeEmpty.tr);
      return false;
    }
    businessNameState.clearError();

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

  void onChangeCreateForExistingClient(bool? value) {
    isCreateForExistingClient.value = value ?? false;
  }

  void onChangeIsWhatsApp(bool? value) {
    isWhatsApp.value = value ?? false;
  }

  void onSelectCreateType(Set<CreateEnquiryType> value) {
    createType.value = value.first;
    onClearAgent();
  }

  void onSelectAgent(FilterUserData? data) async {
    if (data == null) return;

    isInitializing.value = true;
    agentState.value.controller.text = data.name;

    _eventService
        .addEventWithData(AppEvents.getClientsOfAgent, {'agentId': data.id});

    if (agent == null) {
      agent = data.obs;
      isInitializing.value = false;
      return;
    }

    agent!.value = data;
    isInitializing.value = false;
  }

  void onClearAgent() {
    isInitializing.value = true;
    agent = null;
    agentState.clear();
    referredBy = null;
    referredByState.clear();
    isInitializing.value = false;
  }

  void onSelectAccountType(String? value) {
    if (value == null) return;

    AccountType? type = value.toAccountType();

    if (type == null) return;

    selectedAccountType.value = type;
    update();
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

  void onAddUser() {
    if (Get.context?.isMobile ?? false) {
      Get.toNamed(AppRoutes.createUser,
              id: _dashboardController.id, arguments: referredByState.text)
          ?.whenComplete(() => whenCompleteAddUser());
      return;
    }

    _eventService.addEventWithData(AppEvents.getUsers, {});
    Get.dialog(const CreateUserDialog(), arguments: referredByState.text)
        .whenComplete(() => whenCompleteAddUser());
  }

  void whenCompleteAddUser() {
    _eventService.addEventWithData(AppEvents.getUsers, referredByState.text);
  }

  void onSelectCRO(FilterUserData? user) {
    if (user == null) return;

    isInitializing.value = true;
    croState.value.controller.text = user.name;

    if (cro == null) {
      cro = user.obs;
      isInitializing.value = false;
      return;
    }

    cro!.value = user;
    isInitializing.value = false;
  }

  void onClearCRO() {
    isInitializing.value = true;
    cro = null;
    croState.clear();
    isInitializing.value = false;
  }

  void createClient({String? agentId}) async {
    if (isCreatingClient.value || !_isClientValid) return;

    isCreatingClient.value = true;

    final DataResponse response = await _clientUsecase.createClient(
      firstName: nameState.text,
      middleName: middleNameState.text,
      lastName: lastNameState.text,
      email: emailState.text.isEmpty ? null : emailState.text,
      accountType: selectedAccountType.value.id,
      businessName: selectedAccountType.value == AccountType.individual
          ? null
          : businessNameState.text,
      countryCode: int.tryParse(countryCodeState.text) ?? 0,
      number: int.tryParse(mobileNumberState.text) ?? 0,
      isPrimary: true,
      isWhatsApp: isWhatsApp.value,
      referredBy: referredBy?.value.id,
      cro: cro?.value.id,
      agent: agentId ?? agent?.value.id,
    );

    if (response.status.isNotSuccess) {
      isCreatingClient.value = false;

      if (response.status.isConflict) {
        if (response.data is List) {
          final data =
              (response.data as List).map((e) => User.fromJson(e)).toList();

          isConflict.value = true;
          selectUserForCreateClient(data[0]);
          return Get.dialog(ExistingClientsDialog(
            error: response.message,
            users: data,
          )).whenComplete(() {
            selectedUserForCreateClient = null;
            isCreatingClient.value = false;
          });
        }
      }

      return Get.context
          ?.showError('Create Client', message: response.message ?? '');
    }

    Get.context?.showSuccess(response.message ?? '');
    _eventService.addEvent(AppEvents.clientCreated);
    closeDialog();
    clear();
    isCreatingClient.value = false;
  }

  void clear() {
    if (isConflict.value) {
      selectedUserForCreateClient = null;
      return;
    }

    countryCodeState.value.controller.text = '91';
    nameState.clear();
    middleNameState.clear();
    lastNameState.clear();
    emailState.clear();
    mobileNumberState.clear();
    accountTypeState.clear();
    businessNameState.clear();

    cro = null;
    croState.clear();

    referredBy = null;
    referredByState.clear();

    agent = null;
    agentState.clear();

    isWhatsApp.value = false;
    isConflict.value = false;
    isInitializing.value = false;
    isCreatingClient.value = false;
    isCreateClientFromDropdown.value = false;

    selectedUserForCreateClient = null;

    selectedAccountType.value = AccountType.business;
    createType.value = CreateEnquiryType.direct;
  }

  void selectUserForCreateClient(User user) {
    if (selectedUserForCreateClient == null) {
      selectedUserForCreateClient = user.obs;
      return;
    }

    selectedUserForCreateClient!.value = user;
  }

  void createClientForUser() async {
    if (selectedUserForCreateClient == null) return;

    isCreatingClient.value = true;

    final DataResponse response =
        selectedUserForCreateClient!.value.isClient == true
            ? await _accountsUsecase.createAccount(
                clientId: selectedUserForCreateClient!.value.id,
                accountType: selectedAccountType.value.id,
                name: selectedAccountType.value == AccountType.individual
                    ? selectedUserForCreateClient!.value.name.fullName
                    : businessNameState.text,
                number: int.parse(mobileNumberState.text),
                countryCode: int.parse(countryCodeState.text),
              )
            : await _clientUsecase.createClientForUser(
                userId: selectedUserForCreateClient!.value.id,
                accountType: selectedAccountType.value.id,
                businessName:
                    selectedAccountType.value == AccountType.individual
                        ? null
                        : businessNameState.text,
              );

    if (response.status.isNotSuccess) {
      isCreatingClient.value = false;
      return Get.context?.showError(response.message ?? '');
    }

    Get.context?.showSuccess(response.message ?? '');
    isConflict.value = false;
    // Confirmation Dialog
    closeDialog();

    // Create Dialog
    closeDialog();

    _eventService.addEvent(AppEvents.clientCreated);
    clear();
    isCreatingClient.value = false;
  }

  void createClientForExistingUser() async {
    if (selectedExistingClient == null) return;

    isCreatingClient.value = true;

    final DataResponse response = await _accountsUsecase.createAccount(
      clientId: selectedExistingClient!.value.id,
      accountType: selectedAccountType.value.id,
      name: selectedAccountType.value == AccountType.individual
          ? selectedExistingClient!.value.name
          : businessNameState.text,
      number: int.parse(mobileNumberState.text),
      countryCode: int.parse(countryCodeState.text),
      isWhatsApp: isWhatsApp.value,
    );

    if (response.status.isNotSuccess) {
      isCreatingClient.value = false;
      return Get.context?.showError(response.message ?? '');
    }

    Get.context?.showSuccess(response.message ?? '');
    isConflict.value = false;

    // Create Dialog
    closeDialog();

    _eventService.addEvent(AppEvents.clientCreated);
    clear();
    isCreatingClient.value = false;
  }

  void setName(String name) {
    nameState.value.controller.text = name;
    businessNameState.value.controller.text = name;
    isCreateClientFromDropdown.value = true;
  }

  void closeDialog() {
    if (Get.isDialogOpen == true) {
      Get.back();
      return clear();
    }

    if (isCreateClientFromDropdown.value) Get.back(id: _dashboardController.id);
    clear();
  }

  void onSelectClient(FilterUserData? client) {
    if (client == null) return;

    if (client.cro != null) onSelectCRO(client.cro?.toFilterUserData());

    isInitializing.value = true;

    existingClientState.value.controller.text =
        client.user?.name.fullName ?? '';
    mobileNumberState.value.controller.text =
        client.user?.contactNumber?.number.toString() ?? '';
    emailState.value.controller.text = client.user?.email ?? '';
    onChangeIsWhatsApp(client.user?.contactNumber?.isWhatsApp);

    if (selectedExistingClient != null) {
      selectedExistingClient!.value = client;
      isInitializing.value = false;
      return;
    }

    selectedExistingClient = client.obs;
    isInitializing.value = false;
  }

  void onClearClient() {
    selectedExistingClient = null;
    existingClientState.clear();
    _eventService.addEventWithData(AppEvents.getClients, {});
  }
}
