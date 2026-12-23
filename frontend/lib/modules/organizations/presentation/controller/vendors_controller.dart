import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart' hide State;
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart' hide FilterType;
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';
import 'package:taxzilla_app/modules/options/domain/entities/vendor_type.dart';
import 'package:taxzilla_app/modules/organizations/domain/usecases/vendors/vendors_usecase.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/vendor/widget/existing_vendors_dialog.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/filter_values.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/entities/user.dart';
import 'package:taxzilla_app/shared/domain/entities/user_data.dart';
import 'package:taxzilla_app/shared/domain/entities/users_data.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_const.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_routes.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/enum/rows_per_page.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/extension_for_table.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class VendorsController extends GetxController {
  final VendorsUsecase _vendorUseCase;
  final DashboardController _dashboardController;
  final EventService _eventService;

  RxList<UserData> vendors = <UserData>[].obs;
  RxBool isFetchingVendors = false.obs;
  RxBool isPermissionDenied = false.obs;

  List<String> vendorTypeIds = [];

  RxList<VendorType> selectedVendorTypes = <VendorType>[].obs;
  RxList<UserData> searchedVendors = <UserData>[].obs;

  Rx<User>? selectedUserForCreateVendor;
  RxString creatingVendorError = ''.obs;
  RxBool isCreateVendorFromDropdown = false.obs;

  RxInt limit = 10.obs;
  RxInt page = 1.obs;
  RxInt total = 0.obs;
  RxInt totalPage = 1.obs;

  RxInt searchPage = 1.obs;
  RxInt searchTotal = 10.obs;
  RxInt searchTotalPage = 1.obs;

  String get currentPage => isSearch.value
      ? (searchPage.value, searchTotal.value, limit.value).getRange
      : (page.value, total.value, limit.value).getRange;

  bool get canGoToPreviousPage => isSearch.value ? searchPage > 1 : page > 1;

  bool get canGoToNextPage => isSearch.value
      ? searchPage < searchTotalPage.value
      : page < totalPage.value;

  final Rx<TextFieldState> rowsPerPageState = TextFieldState().obs;

  List<UserData> get vendorsData => isSearch.value ? searchedVendors : vendors;

  /// For Create
  Rx<TextFieldState> id = TextFieldState().obs;
  Rx<TextFieldState> nameState = TextFieldState().obs;
  Rx<TextFieldState> emailState = TextFieldState().obs;
  Rx<TextFieldState> mobileNumberState = TextFieldState().obs;
  Rx<TextFieldState> countryCodeState = TextFieldState().obs;
  Rx<TextFieldState> vendorTypeState = TextFieldState().obs;
  RxBool isPrimary = true.obs;
  RxBool isWhatsApp = false.obs;

  RxBool isCreatingVendor = false.obs;
  RxBool isActivatingOrDeactivating = false.obs;

  Rx<TextFieldState> searchState = TextFieldState().obs;
  RxBool isSearch = false.obs;
  RxBool showCancelSearch = true.obs;
  RxBool isSearchExpanded = false.obs;

  PopoverController popoverController = PopoverController();
  Rx<FilterValues> filterValues = FilterValues(
    sortOrder: 'asc',
    isActive: true,
    sortBy: SortBy.nameBy.id,
  ).obs;

  final Map<String, double> columnWidths = {
    'sno': 68,
    'profile': double.nan,
    'type': double.nan,
    'email': double.nan,
    'number': double.nan,
    'active': double.nan,
  };
  RxBool isUpdatingColumnWidth = false.obs;

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  VendorsController(
    this._dashboardController,
    this._vendorUseCase,
    this._eventService,
  );

  @override
  void onInit() {
    super.onInit();
    countryCodeState.value.controller.text = '91';

    _eventService.listenEvent(AppEvents.vendorUpdated, () {
      getVendors();
    });

    getVendors();
  }

  String getIndexValue(int index) {
    return (index, isSearch.value ? searchPage.value : page.value, limit.value)
        .getCurrentIndex;
  }

  void getVendors() async {
    if (isFetchingVendors.value) return;

    isFetchingVendors.value = true;

    final DataResponse<UsersData> response = await _vendorUseCase.getVendors(
      countries: filterValues.value.countries,
      states: filterValues.value.states,
      districts: filterValues.value.districts,
      sortBy: filterValues.value.sortBy,
      sortOrder: filterValues.value.sortOrder,
      createdBy: filterValues.value.createdBy,
      referredBy: filterValues.value.referredBy,
      isActive: filterValues.value.isActive,
      name:
          !isSearch.value || searchState.text.isEmpty ? null : searchState.text,
      limit: limit.value,
      page: isSearch.value ? searchPage.value : page.value,
    );

    if (response.status.isNotSuccess) {
      isFetchingVendors.value = false;
      isPermissionDenied.value = response.status.isPermissionDenied;
      if (isPermissionDenied.value) return;

      return Get.context?.showError('Vendors', message: response.message);
    }

    isFetchingVendors.value = false;
    if (isSearch.value) {
      return setSearchedVendors(response.data);
    }
    setVendors(response.data);
  }

  void setVendors(UsersData? data) {
    if (data == null) return;

    vendors.value = data.items ?? [];
    page.value = data.items.isNotNullOrEmpty() ? data.page ?? 1 : 1;
    total.value = data.total ?? 0;
    totalPage.value = data.items.isNotNullOrEmpty() ? getPages(data.total) : 1;
  }

  void setSearchedVendors(UsersData? data) {
    if (data == null) return;

    searchedVendors.value = data.items ?? [];
    searchTotal.value = data.total ?? 0;
    searchPage.value = data.items.isNotNullOrEmpty() ? data.page ?? 1 : 1;
    searchTotalPage.value =
        data.items.isNotNullOrEmpty() ? getPages(data.total) : 1;
  }

  void searchVendors() {
    if (searchState.text.isEmpty) return;

    isSearch.value = true;
    return getVendors();
  }

  void onSearchChanged(String value) {
    showCancelSearch.value = value.isEmpty;

    if (value.isNotEmpty) searchVendors();
  }

  void clearSearch() {
    isSearch.value = false;
    isSearchExpanded.value = false;
    searchState.clear();
    searchedVendors.value = [];
  }

  void onExpand() {
    isSearchExpanded.toggle();

    if (!isSearchExpanded.value) {
      clearSearch();
    }
  }

  /// Create
  bool get _isVendorValid =>
      _isNameValid &&
      _isEmailValid &&
      _isCountryCodeValid &&
      _isPhoneNumberValid &&
      _isVendorTypeValid;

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

  bool get _isVendorTypeValid {
    if (vendorTypeState.text.isEmpty) {
      vendorTypeState.error(TrConstants.vendorTypeCannotBeEmpty.tr);
    }
    vendorTypeState.clear();
    return true;
  }

  void onCountryCodeChange(String? code) {
    isFetchingVendors.value = true;
    countryCodeState.value.controller.text = code ?? '';
    isFetchingVendors.value = false;
  }

  bool get _isCountryCodeValid {
    if (countryCodeState.text.isEmpty) {
      countryCodeState.error(TrConstants.countryCannotBeEmpty.tr);
      return false;
    }

    countryCodeState.clearError();
    return true;
  }

  void createVendor() async {
    if (isCreatingVendor.value || !_isVendorValid) return;

    isCreatingVendor.value = true;

    final DataResponse response = await _vendorUseCase.createVendor(
      firstName: nameState.text,
      email: emailState.text,
      countryCode: int.tryParse(countryCodeState.text) ?? 0,
      number: int.tryParse(mobileNumberState.text) ?? 0,
      isPrimary: true,
      isWhatsApp: isWhatsApp.value,
      vendorTypes: selectedVendorTypes,
    );

    if (response.status.isNotSuccess) {
      if (response.status.isConflict) {
        if (response.data is List) {
          final data =
              (response.data as List).map((e) => User.fromJson(e)).toList();

          isCreatingVendor.value = false;
          selectUserForCreateVendor(data[0]);
          return Get.dialog(ExistingVendorsDialog(
            error: response.message,
            users: data,
          )).whenComplete(() {
            closeEndDrawer();
            selectedUserForCreateVendor = null;
            isCreatingVendor.value = false;
          });
        }
      }

      isCreatingVendor.value = false;
      return Get.context
          ?.showError('Create Vendor', message: response.message ?? '');
    }

    Get.context?.showSuccess(response.message ?? '');
    closeEndDrawer();
    closeDialog();
    clear();
    getVendors();
    isCreatingVendor.value = false;
  }

  void selectUserForCreateVendor(User user) {
    if (selectedUserForCreateVendor == null) {
      selectedUserForCreateVendor = user.obs;
      return;
    }

    selectedUserForCreateVendor!.value = user;
  }

  void createVendorForUser() async {
    if (selectedUserForCreateVendor == null) return;

    isCreatingVendor.value = true;

    final DataResponse response = await _vendorUseCase
        .createVendorForUser(selectedUserForCreateVendor!.value.id);

    if (response.status.isNotSuccess) {
      isCreatingVendor.value = false;
      creatingVendorError.value = response.message;
      return;
    }

    Get.context?.showSuccess(response.message ?? '');

    closeDialog();
    clear();
    getVendors();
    isCreatingVendor.value = false;
  }

  /// Activate / Deactivate
  void onActivateDeactivate(String vendorId) async {
    if (isActivatingOrDeactivating.value) return;

    isActivatingOrDeactivating.value = true;

    UserData? vendor = vendorsData.firstWhereOrNull((e) => e.id == vendorId);

    if (vendor == null) {
      isActivatingOrDeactivating.value = false;
      return;
    }
    void handleResponse(DataResponse response, {String? title}) {
      if (response.status.isNotSuccess) {
        isCreatingVendor(false);
        isActivatingOrDeactivating(false);
        return Get.context?.showError(title ?? TrConstants.createVendor.tr,
            message: response.message ?? '');
      }

      Get.context?.showSuccess(response.message ?? '');
      closeEndDrawer();
      clear();
      getVendors();
    }

    final DataResponse response = vendor.isActive == true
        ? await _vendorUseCase.deactivateVendor(vendorId)
        : await _vendorUseCase.activateVendor(vendorId);

    handleResponse(response,
        title: vendor.isActive == true
            ? TrConstants.activateAgent.tr
            : TrConstants.deactivateAgent.tr);
  }

  /// Navigation
  void openVendor(int index) {
    Get.toNamed(
      '${AppRoutes.vendors}/${vendors[index].id}',
      id: _dashboardController.id,
    );
  }

  /// Filter
  void clearFilter() {
    searchState.clear();
    isSearch.value = false;
    searchedVendors.value = [];

    filterValues.value = FilterValues(
      isActive: true,
      sortOrder: 'asc',
      sortBy: SortBy.nameBy.id,
    );
    return onFilter();
  }

  void filterVendors(FilterValues data) {
    filterValues.value = data;
    return onFilter();
  }

  void onFilter() {
    page.value = 1;
    searchPage.value = 1;

    onPopOverClose();
    getVendors();
  }

  void onPopOverClose() {
    popoverController.close();
  }

  void clear() {
    countryCodeState.value.controller.text = '91';
    nameState.clear();
    emailState.clear();
    mobileNumberState.clear();
    isCreatingVendor.value = false;
    isActivatingOrDeactivating.value = false;
    isCreateVendorFromDropdown.value = false;
  }

  void clearError() {
    creatingVendorError.value = '';
  }

  void closeDialog() {
    if (Get.isDialogOpen == true) {
      Get.back();
      return clear();
    }

    if (isCreateVendorFromDropdown.value) Get.back(id: _dashboardController.id);
    clear();
  }

  void openEndDrawer() {
    if (scaffoldKey.currentState?.isEndDrawerOpen != true) {
      scaffoldKey.currentState?.openEndDrawer();
    }
  }

  void closeEndDrawer() {
    if (scaffoldKey.currentState?.isEndDrawerOpen == true) {
      scaffoldKey.currentState?.closeEndDrawer();
    }
  }

  int getPages(int? length) {
    return length == null ? 1 : (length / limit.value).ceilToDouble().toInt();
  }

  void changePage(int value) {
    if (isSearch.value) {
      searchPage.value = value;
      getVendors();
      return;
    }

    page.value = value;
    getVendors();
  }

  void previousPage() {
    changePage(isSearch.value ? searchPage.value - 1 : page.value - 1);
  }

  void nextPage() {
    changePage(isSearch.value ? searchPage.value + 1 : page.value + 1);
  }

  void firstPage() {
    changePage(1);
  }

  void lastPage() {
    changePage(isSearch.value ? searchTotalPage.value : totalPage.value);
  }

  void changedLimit(String? value) {
    RowsPerPage? rows = value.toRowsPerPage();
    if (rows == null) return;

    limit.value = rows.value;
    page.value = 1;
    searchPage.value = 1;
    getVendors();
  }

  void onChangeIsWhatsApp(bool? value) {
    isWhatsApp.value = value ?? false;
  }

  void onSelectVendorType(VendorType? type) {
    if (type == null) return;

    isFetchingVendors.value = true;
    if (selectedVendorTypes.any((e) => e.id == type.id)) {
      selectedVendorTypes.removeWhere((e) => e.id == type.id);
    } else {
      selectedVendorTypes.add(type);
    }

    isFetchingVendors.value = false;
  }

  void setName(String text) {
    nameState.value.controller.text = text;
    isCreateVendorFromDropdown.value = true;
  }

  bool onColumnResizeUpdate(ColumnResizeUpdateDetails details) {
    if (details.width < AppSizes.tableColumnMinWidth) return false;

    isUpdatingColumnWidth.value = true;
    columnWidths[details.column.columnName] = details.width;
    isUpdatingColumnWidth.value = false;
    return true;
  }
}
