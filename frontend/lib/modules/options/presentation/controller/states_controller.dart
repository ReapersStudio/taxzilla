import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:flutter/material.dart' hide State;
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart' hide FilterType;
import 'package:taxzilla_app/modules/options/domain/entities/country.dart';
import 'package:taxzilla_app/modules/options/domain/entities/state.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/state/states_usecase.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/states/widgets/activate_deactivate_state_dialog.dart';
import 'package:taxzilla_app/modules/organizations/domain/resources/enum/filter_type.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class StatesController extends GetxController {
  final StatesUsecase _statesUsecase;

  RxList<State> states = <State>[].obs;
  RxBool isFetchingStates = false.obs;
  RxBool isPermissionDenied = false.obs;

  Rx<TextFieldState> nameState = TextFieldState().obs;
  Rx<Country>? selectedCountry;
  Rx<TextFieldState> countryState = TextFieldState().obs;
  RxBool isCreatingState = false.obs;

  RxBool isEdit = false.obs;
  Rx<State>? selectedState;

  RxBool isActivatingOrDeactivating = false.obs;

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  late PopoverController popoverController;
  Rx<FilterType?> selectedStatusType = FilterType.active.obs;
  RxString selectedCountryName = ''.obs;
  RxList<Country> countriesFilteredData = <Country>[].obs;
  Rx<TextFieldState> countriesFilterState = TextFieldState().obs;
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
    'country': double.nan,
    'edit': double.nan,
    'active': double.nan,
  };
  RxBool isUpdatingColumnWidth = false.obs;

  StatesController(this._statesUsecase);

  @override
  void onInit() {
    super.onInit();

    getStates();
    popoverController = PopoverController();
  }

  Future<void> getStates() async {
    if (isFetchingStates.value) return;
    isFetchingStates(true);

    final response = await _statesUsecase.getStates(
      countries: countriesFilteredData.map((e) => e.name ?? '').toList(),
      sortBy: selectedSortByType.value.id,
      sortOrder: sortOrderType,
      isActive: statusType,
    );

    if (response.status.isNotSuccess) {
      isFetchingStates(false);
      isPermissionDenied.value = response.status.isPermissionDenied;
      if (isPermissionDenied.value) return;

      return Get.context
          ?.showError('States', message: response.message ?? 'Try again');
    }

    states.value = response.data ?? [];
    isFetchingStates(false);
  }

  void onCountryChange(Country? country) {
    if (country == null) return;

    countryState.value.controller.text = country.name ?? '';

    isFetchingStates.value = true;
    if (selectedCountry == null) {
      selectedCountry = country.obs;
      isFetchingStates.value = false;
      return;
    }

    selectedCountry!.value = country;
    isFetchingStates.value = false;
  }

  bool get _isCreateStateValid {
    if (isCreatingState.value) return false;

    if (nameState.text.isEmpty) {
      nameState.error(TrConstants.stateNameCannotBeEmpty.tr);
      return false;
    }
    nameState.clearError();

    if (countryState.text.isEmpty) {
      countryState.error(TrConstants.countryCannotBeEmpty.tr);
      return false;
    }
    countryState.clearError();

    return true;
  }

  void createOrUpdateState() {
    return isEdit.value ? updateState() : createState();
  }

  void createState() async {
    if (!_isCreateStateValid) return;

    isCreatingState(true);

    final DataResponse<State> response = await _statesUsecase.createState(
      name: nameState.text,
      country: countryState.text,
    );

    handleResponse(response);
  }

  void updateState() async {
    if (selectedState == null || !_isCreateStateValid) return;

    isCreatingState(true);

    final DataResponse<State> response = await _statesUsecase.updateState(
      id: selectedState!.value.id,
      name: nameState.text,
      country: countryState.text,
    );

    handleResponse(response);
  }

  void handleResponse(DataResponse<State> response, {String? title}) {
    if (response.status.isNotSuccess) {
      isCreatingState(false);
      isActivatingOrDeactivating(false);
      return Get.context?.showError(
          title ??
              (isEdit.value
                  ? TrConstants.updateState.tr
                  : TrConstants.createState.tr),
          message: response.message ?? '');
    }

    Get.context?.showSuccess(response.message ?? '');
    closeDialog();
    closeDrawer();
    clear();
    getStates();
  }

  void closeDialog() {
    if (Get.isDialogOpen == true) {
      Get.back();
    }
  }

  void selectState(String stateId) {
    State? state = getStateFromId(stateId);

    if (state == null) return;

    openDrawer();
    setState(state);
  }

  void onActivateDeactivate(String stateId) async {
    State? state = getStateFromId(stateId);

    if (state == null) {
      isActivatingOrDeactivating(false);
      return;
    }

    Get.dialog(ActivateDeactivateStateDialog(
      name: state.name ?? '',
      isActive: state.isActive == true,
      onConfirm: () => activateDeactivate(state),
    ));
  }

  void activateDeactivate(State state) async {
    if (isActivatingOrDeactivating.value) return;

    isActivatingOrDeactivating(true);

    state.isActive == true
        ? deactivateState(state.id)
        : activateState(state.id);
  }

  void activateState(String stateId) async {
    final DataResponse<State> response =
        await _statesUsecase.activateState(stateId);

    handleResponse(response, title: TrConstants.activateState.tr);
  }

  void deactivateState(String stateId) async {
    final DataResponse<State> response =
        await _statesUsecase.deactivateState(stateId);

    handleResponse(response, title: TrConstants.deactivateState.tr);
  }

  State? getStateFromId(String id) {
    if (states.any((e) => e.id == id)) {
      return states.firstWhereOrNull((e) => e.id == id);
    }

    return null;
  }

  void setState(State state) {
    isEdit(true);
    nameState.value.controller.text = state.name ?? '';
    countryState.value.controller.text = state.country ?? '';

    if (selectedState != null) {
      selectedState!(state);
      return;
    }

    selectedState = state.obs;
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
    countryState.clear();
    isCreatingState(false);
    isFetchingStates(false);
    isEdit(false);
    isActivatingOrDeactivating(false);
    selectedState = null;
  }

  void onChangeCountries(Country? data) {
    if (data == null) return;

    if (countriesFilteredData.any((e) => e.id == data.id)) {
      countriesFilteredData.removeWhere((e) => e.id == data.id);
    } else {
      countriesFilteredData.add(data);
    }

    countriesFilterState.clear();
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
    getStates();
  }

  void onFilterClear() {
    if (countriesFilteredData.isNotEmpty ||
        selectedStatusType.value != FilterType.active ||
        selectedSortByType.value != SortBy.nameBy ||
        !isAscending.value) {
      countriesFilteredData.clear();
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

  bool onColumnResizeUpdate(ColumnResizeUpdateDetails details) {
    if (details.width < AppSizes.tableColumnMinWidth) return false;

    isUpdatingColumnWidth.value = true;
    columnWidths[details.column.columnName] = details.width;

    isUpdatingColumnWidth.value = false;

    return true;
  }
}
