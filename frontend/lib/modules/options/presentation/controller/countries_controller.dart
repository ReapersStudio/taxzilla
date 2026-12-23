import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart' hide FilterType;
import 'package:taxzilla_app/modules/options/domain/entities/country.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/countries/countries_usecase.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/countries/widgets/activate_deactivate_country_dialog.dart';
import 'package:taxzilla_app/modules/organizations/domain/resources/enum/filter_type.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class CountriesController extends GetxController {
  final CountriesUseCase _countriesUseCase;

  RxList<Country> countries = <Country>[].obs;
  RxBool isFetchingCountries = false.obs;
  RxBool isPermissionDenied = false.obs;

  Rx<TextFieldState> nameState = TextFieldState().obs;
  Rx<TextFieldState> shortNameState = TextFieldState().obs;
  Rx<TextFieldState> codeState = TextFieldState().obs;
  RxBool isCreatingCountry = false.obs;

  Rx<Country>? selectedCountry;
  RxBool isEdit = false.obs;

  RxBool isActivatingOrDeactivating = false.obs;

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  late PopoverController popoverController;
  Rx<FilterType?> selectedStatusType = FilterType.active.obs;
  Rx<TextFieldState> sortByTypeState = TextFieldState().obs;
  Rx<SortBy> selectedSortByType = SortBy.nameBy.obs;
  RxBool isAscending = true.obs;

  bool? get statusType => selectedStatusType.value == FilterType.any
      ? null
      : selectedStatusType.value == FilterType.active
          ? true
          : false;

  String? get sortOrderType => isAscending.value ? 'asc' : 'desc';

  final Map<String, double> columnWidths = {
    'sno': 64,
    'name': double.nan,
    'shortName': double.nan,
    'code': double.nan,
    'edit': double.nan,
    'active': double.nan,
  };
  RxBool isUpdatingColumnWidth = false.obs;

  CountriesController(this._countriesUseCase);

  @override
  void onInit() {
    super.onInit();
    getCountries();
    popoverController = PopoverController();
  }

  Future<void> getCountries() async {
    if (isFetchingCountries.value) return;
    isFetchingCountries(true);

    final DataResponse<List<Country>> response =
        await _countriesUseCase.getCountries(
      isActive: statusType,
      sortBy: selectedSortByType.value.id,
      sortOrder: sortOrderType,
    );

    if (response.status.isNotSuccess) {
      isFetchingCountries(false);
      isPermissionDenied.value = response.status.isPermissionDenied;
      if (isPermissionDenied.value) return;

      return Get.context
          ?.showError('Countries', message: response.message ?? 'Try again');
    }
    countries.value = response.data ?? [];
    isFetchingCountries(false);
  }

  bool get _isCreateCountryValid {
    if (isCreatingCountry.value) return false;

    if (nameState.text.isEmpty) {
      nameState.error(TrConstants.countryNameCannotBeEmpty.tr);
      return false;
    }
    nameState.clearError();

    if (shortNameState.text.isEmpty) {
      shortNameState.error(TrConstants.shortNameCannotBeEmpty.tr);
      return false;
    }
    shortNameState.clearError();

    if (codeState.text.isEmpty) {
      codeState.error(TrConstants.countryCodeCannotBeEmpty.tr);
      return false;
    }
    codeState.clearError();

    return true;
  }

  void createOrUpdateCountry() {
    return isEdit.value ? updateCountry() : createCountry();
  }

  void createCountry() async {
    if (!_isCreateCountryValid) return;

    isCreatingCountry(true);

    final DataResponse<Country> response =
        await _countriesUseCase.createCountry(
      name: nameState.text,
      shortName: shortNameState.text.toUpperCase(),
      code: int.tryParse(codeState.text) ?? 0,
    );

    handleResponse(response);
  }

  void updateCountry() async {
    if (selectedCountry == null || !_isCreateCountryValid) return;

    isCreatingCountry(true);

    final DataResponse<Country> response =
        await _countriesUseCase.updateCountry(
      id: selectedCountry!.value.id,
      name: nameState.text,
      shortName: shortNameState.text.toUpperCase(),
      code: int.tryParse(codeState.text) ?? 0,
    );

    handleResponse(response);
  }

  void handleResponse(DataResponse<Country> response, {String? title}) {
    if (response.status.isNotSuccess) {
      isCreatingCountry(false);
      isActivatingOrDeactivating(false);
      return Get.context?.showError(
          title ??
              (isEdit.value
                  ? TrConstants.updateCountry.tr
                  : TrConstants.createCountry.tr),
          message: response.message ?? '');
    }

    Get.context?.showSuccess(response.message ?? '');
    closeDialog();
    closeDrawer();
    clear();
    getCountries();
  }

  void selectCountry(String countryId) {
    Country? country = getCountryFromId(countryId);

    if (country == null) return;

    openDrawer();
    setCountry(country);
  }

  void onActivateDeactivate(String countryId) async {
    Country? country = getCountryFromId(countryId);

    if (country == null) {
      isActivatingOrDeactivating.value = false;
      return;
    }

    Get.dialog(ActivateDeactivateCountryDialog(
      name: country.name ?? '',
      isActive: country.isActive == true,
      onConfirm: () => activateDeactivate(country),
    ));
  }

  void activateDeactivate(Country country) async {
    if (isActivatingOrDeactivating.value) return;

    isActivatingOrDeactivating.value = true;

    final DataResponse<Country> response = country.isActive == true
        ? await _countriesUseCase.deactivateCountry(country.id)
        : await _countriesUseCase.activateCountry(country.id);

    handleResponse(response,
        title: country.isActive == true
            ? TrConstants.deactivateCountry.tr
            : TrConstants.activateCountry.tr);
  }

  Country? getCountryFromId(String id) {
    if (countries.any((e) => e.id == id)) {
      return countries.firstWhereOrNull((e) => e.id == id);
    }

    return null;
  }

  void closeDialog() {
    if (Get.isDialogOpen == true) {
      Get.back();
    }
  }

  void setCountry(Country country) {
    isEdit(true);
    nameState.value.controller.text = country.name ?? '';
    shortNameState.value.controller.text = country.shortName ?? '';
    codeState.value.controller.text = country.code?.toString() ?? '';

    if (selectedCountry != null) {
      selectedCountry!(country);
      return;
    }

    selectedCountry = country.obs;
  }

  void openDrawer() {
    if (scaffoldKey.currentState?.isEndDrawerOpen != true) {
      scaffoldKey.currentState?.openEndDrawer();
    }
  }

  void closeDrawer() {
    if (scaffoldKey.currentState?.isEndDrawerOpen == true) {
      scaffoldKey.currentState?.closeEndDrawer();
    }
  }

  void clear() {
    nameState.clear();
    shortNameState.clear();
    codeState.clear();
    isCreatingCountry(false);
    isFetchingCountries(false);
    isActivatingOrDeactivating(false);
    isEdit(false);
    selectedCountry = null;
  }

  void onSortTypeChange(String? id) {
    if (id == null) return;
    if (sortByList.any((e) => e.id == id)) {
      SortBy? sortType = sortByList.firstWhereOrNull(
        (e) => e.id == id,
      );

      if (sortType == null) return;
      sortByTypeState.value.controller.text = sortType.name;
      selectedSortByType.value = sortType;
    }
  }

  void onSortOrderChange() {
    isAscending(!isAscending.value);
  }

  void onFilter() {
    onPopOverClose();
    getCountries();
  }

  void onFilterClear() {
    if (selectedStatusType.value != FilterType.active ||
        selectedSortByType.value != SortBy.nameBy ||
        !isAscending.value) {
      selectedStatusType.value = FilterType.active;
      selectedSortByType.value = SortBy.nameBy;
      isAscending.value = true;

      return onFilter();
    }
    onPopOverClose();
  }

  void onPopOverClose() {
    popoverController.close();
  }

  void onChangedFilter(FilterType? value) {
    selectedStatusType.value = value;
  }

  bool onColumnResizeUpdate(ColumnResizeUpdateDetails details) {
    if (details.width < AppSizes.tableColumnMinWidth) return false;

    isUpdatingColumnWidth.value = true;
    columnWidths[details.column.columnName] = details.width;

    isUpdatingColumnWidth.value = false;

    return true;
  }
}
