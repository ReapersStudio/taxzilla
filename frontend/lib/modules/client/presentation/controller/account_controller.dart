import 'package:extension_kit/extension_kit.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/domain/entities/account.dart';
import 'package:taxzilla_app/modules/client/domain/resource/enum/account_type.dart';
import 'package:taxzilla_app/modules/client/domain/resource/enum/core_business.dart';
import 'package:taxzilla_app/modules/client/domain/resource/enum/entity_type.dart';
import 'package:taxzilla_app/modules/client/domain/usecases/account/accounts_usecase.dart';
import 'package:taxzilla_app/modules/client/presentation/pages/account/widget/account_picture_dialog.dart';
import 'package:taxzilla_app/modules/document/domain/resources/file_type.dart';
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';
import 'package:taxzilla_app/modules/options/domain/entities/industry.dart';
import 'package:taxzilla_app/modules/options/domain/entities/sub_industry.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/domain/entities/user_data.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_const.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_routes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class AccountController extends GetxController
    with GetTickerProviderStateMixin {
  final AccountsUsecase _accountUsecase;
  final EventService _eventService;
  final DashboardController _dashboardController;

  Rx<Account>? selectedAccount;
  Rx<TextFieldState> accountDropdownState = TextFieldState().obs;

  RxBool isFetchingAccount = false.obs;
  RxBool isUpdatingAccount = false.obs;

  RxString id = ''.obs;
  RxBool isEditMode = false.obs;
  Rx<TextFieldState> nameState = TextFieldState().obs;
  Rx<TextFieldState> primaryEmailState = TextFieldState().obs;
  Rx<TextFieldState> clientState = TextFieldState().obs;
  Rx<TextFieldState> accountTypeState = TextFieldState().obs;
  Rx<TextFieldState> entityTypeState = TextFieldState().obs;
  Rx<TextFieldState> aadharNoState = TextFieldState().obs;
  Rx<TextFieldState> cinNoState = TextFieldState().obs;
  Rx<TextFieldState> panNoState = TextFieldState().obs;
  Rx<TextFieldState> industryState = TextFieldState().obs;
  Rx<TextFieldState> subIndustryState = TextFieldState().obs;
  Rx<TextFieldState> agentState = TextFieldState().obs;
  Rx<TextFieldState> croState = TextFieldState().obs;
  Rx<TextFieldState> employeeCountState = TextFieldState().obs;
  Rx<TextFieldState> turnOverState = TextFieldState().obs;
  Rx<TextFieldState> incorporationDateState = TextFieldState().obs;
  Rx<TextFieldState> countryCodeState = TextFieldState().obs;
  Rx<TextFieldState> mobileNumberState = TextFieldState().obs;
  Rx<DateTime>? selectedIncorporationDate;

  Rx<FilterUserData>? selectedCro;
  Rx<FilterUserData>? selectedAgent;

  Rx<TextFieldState> coreBusinessState = TextFieldState().obs;
  RxList<CoreBusiness> coreBusinesses = <CoreBusiness>[].obs;

  TabController? tabController;
  RxInt selectedTab = 0.obs;

  Rx<PlatformFile>? selectedFile;
  RxBool isProfileHovered = false.obs;
  RxBool isUpdatingProfile = false.obs;

  RxBool isPrimary = false.obs;
  RxBool isWhatsApp = false.obs;
  Rx<DateTime>? incorporationDate;

  Rx<UserData>? selectedClient;
  Rx<Industry>? selectedIndustry;
  Rx<SubIndustry>? selectedSubIndustry;
  Rx<AccountType>? selectedAccountType;
  Rx<EntityType>? selectedEntityType;

  RxBool isTransferring = false.obs;

  AccountController(
    this._accountUsecase,
    this._dashboardController,
    this._eventService,
  );

  @override
  void onInit() {
    super.onInit();
    setTabController();

    countryCodeState.value.controller.text = '91';

    Uri currentRoute = Uri.parse(_dashboardController.currentRoute.toString());
    if (currentRoute.path.contains('documents/')) {
      final data = currentRoute.pathSegments;
      id.value = data[data.length - 3];
    } else if (currentRoute.path.contains('documents')) {
      final data = currentRoute.pathSegments;
      id.value = data[data.length - 2];
    } else {
      id.value = currentRoute.pathSegments.last;
    }
    getAccountDetails(currentRoute);

    if (Get.arguments != null) {
      Map<String, dynamic> arguments = Map<String, dynamic>.from(Get.arguments);

      int? defaultTab = arguments['defaultTab'];

      if (defaultTab != null && defaultTab != 0) {
        onChangeTab(true, defaultTab);
      }
    }
  }

  void setTabController() {
    if (tabController != null) return;

    tabController = TabController(length: 2, vsync: this);
    tabController!.addListener(() {
      selectedTab.value = tabController?.index ?? 0;
    });
  }

  void onChangeTab(bool isSelected, int tab) {
    if (tabController == null) return;

    tabController!.index = tab;
  }

  bool isValidObjectId(String id) {
    if (id.length != 24) return false;
    return RegExp(r'^[0-9a-fA-F]+$').hasMatch(id);
  }

  void getAccountDetails(Uri route) {
    if (id.value.isNotEmpty && route.path.contains(AppRoutes.accounts)) {
      getAccountDetailsById(id: id.value);
      return;
    }
  }

  bool get _isNameValid {
    if (nameState.text.isEmpty) {
      nameState.error(TrConstants.nameCannotBeEmpty.tr);
      return false;
    }
    nameState.clearError();

    return true;
  }

  bool get _isAccountTypeValid {
    if (accountTypeState.text.isEmpty) {
      accountTypeState.error(TrConstants.accountTypeCannotBeEmpty.tr);
      return false;
    }
    accountTypeState.clearError();

    return true;
  }

  bool get _isEntityTypeValid {
    if (entityTypeState.text.isEmpty) {
      entityTypeState.error('Entity type cannot be empty');
      return false;
    }
    entityTypeState.clearError();

    return true;
  }

  bool get _isAadharValid {
    if (aadharNoState.text.isNotEmpty && !aadharNoState.text.isValidAadhar) {
      aadharNoState.error(TrConstants.invalidAadharErrorText.tr);
      return false;
    }

    aadharNoState.clearError();
    return true;
  }

  bool get _isCINValid {
    if (cinNoState.text.isNotEmpty && !cinNoState.text.isValidCIN) {
      cinNoState.error(TrConstants.invalidCINErrorText.tr);
      return false;
    }

    cinNoState.clearError();
    return true;
  }

  bool get _isPanValid {
    if (panNoState.text.isNotEmpty && !panNoState.text.isValidPAN) {
      panNoState.error(TrConstants.invalidPanErrorText.tr);
      return false;
    }

    panNoState.clearError();
    return true;
  }

  bool get _isEmailValid {
    if (primaryEmailState.text.isNotEmpty && !primaryEmailState.text.isEmail) {
      primaryEmailState.error(TrConstants.notValidEmail.tr);
      return false;
    }

    primaryEmailState.clearError();
    return true;
  }

  bool get isPhoneNumberValid {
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
    isFetchingAccount.value = true;
    countryCodeState.value.controller.text = code;
    isFetchingAccount.value = false;
  }

  bool get isCountryCodeValid {
    if (countryCodeState.text.isEmpty) {
      countryCodeState.error(TrConstants.countryCannotBeEmpty.tr);
      return false;
    }

    countryCodeState.clearError();
    return true;
  }

  void onChangeIsPrimary(bool? value) {
    isPrimary.value = value ?? false;
  }

  void onChangeIsWhatsApp(bool? value) {
    isWhatsApp.value = value ?? false;
  }

  void onSelectAccountType(String? value) {
    if (value == null) return;

    AccountType? type = value.toAccountType();

    if (type == null) return;

    if (selectedAccountType == null) {
      selectedAccountType = type.obs;
      return;
    }

    selectedAccountType!.value = type;
  }

  void onSelectEntityType(String? value) {
    if (value == null) return;

    EntityType? type = value.toEntityType();

    if (type == null) return;

    if (selectedEntityType == null) {
      selectedEntityType = type.obs;
      return;
    }

    selectedEntityType!.value = type;
  }

  void onSelectIndustry(Industry? industry) {
    if (industry == null) return;

    isFetchingAccount.value = true;
    industryState.value.controller.text = industry.name ?? '';
    _eventService.addEventWithData(
        AppEvents.getSubIndustriesOfIndustry, industry.id);

    if (selectedIndustry == null) {
      selectedIndustry = industry.obs;
      isFetchingAccount.value = false;
      return;
    }

    selectedIndustry!.value = industry;
    isFetchingAccount.value = false;
  }

  void onSelectSubIndustry(SubIndustry? subIndustry) {
    if (subIndustry == null) return;

    isFetchingAccount.value = true;
    subIndustryState.value.controller.text = subIndustry.name ?? '';

    if (selectedSubIndustry == null) {
      selectedSubIndustry = subIndustry.obs;
      isFetchingAccount.value = false;
      return;
    }

    selectedSubIndustry!.value = subIndustry;
    isFetchingAccount.value = false;
  }

  bool get _isFormValid =>
      _isAadharValid &&
      _isAccountTypeValid &&
      _isCINValid &&
      _isEntityTypeValid &&
      _isEmailValid &&
      _isNameValid &&
      _isPanValid;

  void editAccount() {
    isEditMode.toggle();
    if (!isEditMode.value) return setAccount(selectedAccount?.value);
  }

  Future<void> getAccountDetailsById({required String id}) async {
    if (id.isEmpty) return;
    if (isFetchingAccount.value) return;

    isFetchingAccount(true);

    final DataResponse<Account> response =
        await _accountUsecase.getAccountDetailsById(id);

    if (response.status.isNotSuccess) {
      isFetchingAccount(false);
      return Get.context
          ?.showError('Get Account', message: response.message ?? '');
    }

    setAccount(response.data);
    isFetchingAccount(false);
  }

  void selectIncorporationDate(DateTime? date) {
    if (date == null) return;

    incorporationDateState.value.controller.text = date.toDDMMYYYY;

    if (selectedIncorporationDate == null) {
      selectedIncorporationDate = date.obs;
      return;
    }

    selectedIncorporationDate!(date);
  }

  void pickDate() async {
    if (Get.context == null) return;
    DateTime? pickedDate = await showDatePicker(
      context: Get.context!,
      lastDate: DateTime.now(),
      firstDate: AppConstants.firstDate,
      initialDate: selectedIncorporationDate?.value ?? DateTime.now(),
    );

    selectIncorporationDate(pickedDate);
  }

  void setAccount(Account? account) {
    if (account == null) return;

    nameState.value.controller.text = account.name ?? '';
    primaryEmailState.value.controller.text = account.primaryEmail ?? '';
    mobileNumberState.value.controller.text =
        account.contactNumbers?[0].number.toString() ?? '';
    countryCodeState.value.controller.text =
        account.contactNumbers?[0].countryCode.toString() ?? '';
    isPrimary.value = account.contactNumbers?[0].isPrimary ?? false;
    isWhatsApp.value = account.contactNumbers?[0].isWhatsApp ?? false;
    onSelectAccountType(account.accountType);
    onSelectEntityType(account.entityType);
    onSelectIndustry(account.industry);
    onSelectCro(account.cro?.toFilterUserData());
    onSelectAgent(account.agent?.toFilterUserData());
    onSelectSubIndustry(account.subIndustry);
    coreBusinesses.value =
        getCoreBusinessFromAccount(account.coreBusiness ?? []);
    cinNoState.value.controller.text = account.cinNo?.toString() ?? '';
    aadharNoState.value.controller.text = account.aadharNo?.toString() ?? '';
    panNoState.value.controller.text = account.panNo ?? '';
    employeeCountState.value.controller.text =
        account.employeeCount?.toString() ?? '';
    turnOverState.value.controller.text = account.turnOver?.toString() ?? '';
    selectIncorporationDate(account.incorporationDate);

    if (selectedAccount == null) {
      selectedAccount = account.obs;
      return;
    }

    selectedAccount!.value = account;
  }

  List<CoreBusiness> getCoreBusinessFromAccount(List<String> business) {
    List<CoreBusiness> list = [];
    for (var item in business) {
      CoreBusiness? core = item.toCoreBusiness();
      if (core == null) continue;
      list.add(core);
    }

    return list;
  }

  Future<void> updateAccount() async {
    if (isUpdatingAccount.value || selectedAccount == null || !_isFormValid) {
      return;
    }

    isUpdatingAccount(true);

    final DataResponse<Account> response = await _accountUsecase.updateAccount(
      id: selectedAccount!.value.id,
      name: nameState.text,
      entityType: selectedEntityType!.value.id,
      accountType: selectedAccountType!.value.id,
      aadharNo: int.tryParse(aadharNoState.text),
      countryCode: int.tryParse(countryCodeState.text),
      number: int.tryParse(mobileNumberState.text),
      isPrimary: isPrimary.value,
      isWhatsApp: isWhatsApp.value,
      cinNo: cinNoState.text,
      employeeCount: int.tryParse(employeeCountState.text),
      incorporationDate: selectedIncorporationDate?.value,
      industry: selectedIndustry?.value.id,
      subIndustry: selectedSubIndustry?.value.id,
      panNo: panNoState.text.isEmpty ? null : panNoState.text,
      primaryEmail:
          primaryEmailState.text.isEmpty ? null : primaryEmailState.text,
      turnOver: int.tryParse(turnOverState.text),
      agent: selectedAgent?.value.id,
      cro: selectedCro?.value.id,
      coreBusiness: coreBusinesses,
    );

    if (response.status.isNotSuccess) {
      isUpdatingAccount(false);
      return Get.context
          ?.showError('Update Account', message: response.message ?? '');
    }

    setAccount(response.data);
    isUpdatingAccount(false);
    editAccount();
    Get.context?.showSuccess(response.message);
  }

  void openDocuments() {
    if (selectedAccount == null) return;

    Get.toNamed(
      '${AppRoutes.accounts}/${selectedAccount!.value.id}/documents',
      id: _dashboardController.id,
    );
  }

  void updateProfilePicture() async {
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

    final DataResponse response = await _accountUsecase.updatePicture(
      fileName: selectedFile!.value.name,
      file: selectedFile!.value.bytes!,
      fileType: fileType,
      id: id.value,
    );

    /// Alert box close.
    Get.back();

    if (response.status.isNotSuccess) {
      isUpdatingProfile.value = false;
      return Get.context?.showError(
        TrConstants.updateProfilePicture.tr,
        message: response.message ?? '',
      );
    }
    getAccountDetailsById(id: id.value);
    isUpdatingProfile.value = false;
    return Get.context?.showSuccess(response.message ?? '');
  }

  Future<void> pickImage() async {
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
          : Get.dialog(const AccountPictureDialog()).whenComplete(() {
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

  void onHoveredPicture(bool value) {
    isProfileHovered.value = value;
  }

  void onSelectAgent(FilterUserData? agent) async {
    if (agent == null) return;

    isFetchingAccount.value = true;
    agentState.value.controller.text = agent.name;
    if (selectedAgent == null) {
      selectedAgent = agent.obs;
      isFetchingAccount.value = false;
      return;
    }

    selectedAgent!.value = agent;
    isFetchingAccount.value = false;
  }

  void onSelectCro(FilterUserData? employee) {
    if (employee == null) return;

    isFetchingAccount.value = true;
    croState.value.controller.text = employee.name;
    if (selectedCro == null) {
      selectedCro = employee.obs;
      isFetchingAccount.value = false;
      return;
    }

    selectedCro!.value = employee;
    isFetchingAccount.value = false;
  }

  void onSelectCoreBusiness(String? id) {
    CoreBusiness? core = id.toCoreBusiness();
    if (core == null) return;

    if (coreBusinesses.any((e) => e.id == id)) {
      coreBusinesses.removeWhere((e) => e.id == id);
    } else {
      coreBusinesses.add(core);
    }

    coreBusinessState.clear();
  }

  void transferAccount() {}
}
