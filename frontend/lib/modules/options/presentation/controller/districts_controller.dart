import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:flutter/material.dart' hide State;
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart' hide FilterType;
import 'package:taxzilla_app/modules/options/domain/entities/district.dart';
import 'package:taxzilla_app/modules/options/domain/entities/state.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/districts/districts_usecase.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/districts/widgets/activate_deactivate_district_dialog.dart';
import 'package:taxzilla_app/modules/organizations/domain/resources/enum/filter_type.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class DistrictsController extends GetxController {
  final DistrictsUsecase _districtsUsecase;

  RxList<District> districts = <District>[].obs;
  RxBool isFetchingDistricts = false.obs;
  RxBool isPermissionDenied = false.obs;

  Rx<TextFieldState> nameState = TextFieldState().obs;
  Rx<TextFieldState> stateState = TextFieldState().obs;
  Rx<State>? selectedState;
  RxBool isCreatingDistrict = false.obs;

  RxBool isEdit = false.obs;
  Rx<District>? selectedDistrict;

  RxBool isActivatingOrDeactivating = false.obs;

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  RxList<State> statesFilteredData = <State>[].obs;
  Rx<TextFieldState> statesFilterState = TextFieldState().obs;
  RxBool isActive = true.obs;
  late PopoverController popoverController;
  Rx<FilterType?> selectedStatusType = FilterType.active.obs;
  Rx<TextFieldState> sortByTypeState = TextFieldState().obs;
  Rx<SortBy> selectedSortByType = SortBy.nameBy.obs;
  RxBool isAscending = true.obs;

  DistrictsController(this._districtsUsecase);

  bool? get statusType => selectedStatusType.value == FilterType.any
      ? null
      : selectedStatusType.value == FilterType.active
          ? true
          : false;

  String? get sortOrderType => isAscending.value ? 'asc' : 'desc';

  final Map<String, double> columnWidths = {
    'sno': 64,
    'name': double.nan,
    'state': double.nan,
    'edit': double.nan,
    'active': double.nan,
  };
  RxBool isUpdatingColumnWidth = false.obs;

  @override
  void onInit() {
    super.onInit();
    getDistricts();
    popoverController = PopoverController();
  }

  Future<void> getDistricts() async {
    if (isFetchingDistricts.value) return;
    isFetchingDistricts(true);

    final response = await _districtsUsecase.getDistricts(
      states: statesFilteredData.map((e) => e.name ?? '').toList(),
      sortBy: selectedSortByType.value.id,
      sortOrder: sortOrderType,
      isActive: statusType,
    );
    if (response.status.isNotSuccess) {
      isFetchingDistricts(false);
      isPermissionDenied.value = response.status.isPermissionDenied;
      if (isPermissionDenied.value) return;

      return Get.context
          ?.showError('Districts', message: response.message ?? 'Try again');
    }

    districts.value = response.data ?? [];
    isFetchingDistricts(false);
  }

  void onStateChange(State? state) {
    if (state == null) return;

    stateState.value.controller.text = state.name ?? '';

    if (selectedState == null) {
      selectedState = state.obs;
      return;
    }

    selectedState!.value = state;
  }

  bool get _isCreateCountryValid {
    if (isCreatingDistrict.value) return false;

    if (nameState.text.isEmpty) {
      nameState.error(TrConstants.districtNameCannotBeEmpty.tr);
      return false;
    }
    nameState.clearError();

    if (stateState.text.isEmpty) {
      stateState.error(TrConstants.stateCannotBeEmpty.tr);
      return false;
    }
    stateState.clearError();

    return true;
  }

  void createOrUpdateDistrict() {
    return isEdit.value ? updateDistrict() : createDistrict();
  }

  void createDistrict() async {
    if (!_isCreateCountryValid) return;

    isCreatingDistrict(true);

    final DataResponse<District> response = await _districtsUsecase
        .createDistrict(name: nameState.text, state: stateState.text);

    handleResponse(response);
  }

  void updateDistrict() async {
    if (selectedDistrict == null || !_isCreateCountryValid) return;

    isCreatingDistrict(true);

    final DataResponse<District> response =
        await _districtsUsecase.updateDistrict(
            id: selectedDistrict!.value.id,
            name: nameState.text,
            state: stateState.text);

    handleResponse(response);
  }

  void handleResponse(DataResponse<District> response, {String? title}) {
    if (response.status.isNotSuccess) {
      isCreatingDistrict(false);
      isActivatingOrDeactivating(false);
      return Get.context?.showError(
          title ??
              (isEdit.value
                  ? TrConstants.updateDistrict.tr
                  : TrConstants.createDistrict.tr),
          message: response.message ?? '');
    }

    Get.context?.showSuccess(response.message ?? '');
    closeDialog();
    closeDrawer();
    clear();
    getDistricts();
  }

  void closeDialog() {
    if (Get.isDialogOpen == true) {
      Get.back();
    }
  }

  void selectDistrict(String districtId) {
    District? district = getDistrictFromId(districtId);

    if (district == null) return;

    openDrawer();
    setDistrict(district);
  }

  void onActivateDeactivate(String districtId) async {
    District? district = getDistrictFromId(districtId);

    if (district == null) {
      isActivatingOrDeactivating(false);
      return;
    }

    Get.dialog(ActivateDeactivateDistrictDialog(
      name: district.name ?? '',
      isActive: district.isActive == true,
      onConfirm: () => activateDeactivate(district),
    ));
  }

  void activateDeactivate(District district) async {
    if (isActivatingOrDeactivating.value) return;

    isActivatingOrDeactivating(true);

    district.isActive == true
        ? deactivateDistrict(district.id)
        : activateDistrict(district.id);
  }

  void activateDistrict(String districtId) async {
    final DataResponse<District> response =
        await _districtsUsecase.activateDistrict(id: districtId);

    handleResponse(response, title: TrConstants.activateDistrict.tr);
  }

  void deactivateDistrict(String districtId) async {
    final DataResponse<District> response =
        await _districtsUsecase.deactivateDistrict(id: districtId);

    handleResponse(response, title: TrConstants.deactivateDistrict.tr);
  }

  District? getDistrictFromId(String id) {
    if (districts.any((e) => e.id == id)) {
      return districts.firstWhereOrNull((e) => e.id == id);
    }

    return null;
  }

  void setDistrict(District district) {
    isEdit(true);
    nameState.value.controller.text = district.name ?? '';
    stateState.value.controller.text = district.state ?? '';

    if (selectedDistrict != null) {
      selectedDistrict!(district);
      return;
    }

    selectedDistrict = district.obs;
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
    stateState.clear();
    isCreatingDistrict(false);
    isFetchingDistricts(false);
    isEdit(false);
    isActivatingOrDeactivating(false);
    selectedDistrict = null;
  }

  void onChangeStates(State? data) {
    if (data == null) return;

    if (statesFilteredData.any((e) => e.id == data.id)) {
      statesFilteredData.removeWhere((e) => e.id == data.id);
    } else {
      statesFilteredData.add(data);
    }

    statesFilterState.clear();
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

  void onFilter() {
    onPopOverClose();
    getDistricts();
  }

  void onSortOrderChange() {
    isAscending(!isAscending.value);
  }

  void onFilterClear() {
    if (statesFilteredData.isNotEmpty ||
        selectedStatusType.value != FilterType.active ||
        selectedSortByType.value != SortBy.nameBy ||
        !isAscending.value) {
      statesFilteredData.clear();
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
