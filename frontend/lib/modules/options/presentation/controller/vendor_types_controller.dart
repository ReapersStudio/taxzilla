import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart' hide FilterType;
import 'package:taxzilla_app/modules/options/domain/entities/vendor_type.dart';
import 'package:taxzilla_app/modules/options/domain/entities/vendor_type_data.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/vendors_type/widget/activate_deactivate_vendor_type_dialog.dart';
import 'package:taxzilla_app/modules/organizations/domain/resources/enum/filter_type.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/vendor_types/vendor_types_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class VendorTypesController extends GetxController {
  final VendorTypesUsecase _vendortypeUseCase;
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  late PopoverController popoverController;

  RxList<VendorType> vendorTypes = <VendorType>[].obs;
  RxBool isFetchingVendorTypes = false.obs;
  RxBool isPermissionDenied = false.obs;

  Rx<TextFieldState> nameState = TextFieldState().obs;
  RxBool isCreatingVendorType = false.obs;

  Rx<VendorType>? selectedVendorType;
  RxBool isEdit = false.obs;

  RxBool isActivatingOrDeactivating = false.obs;

  Rx<FilterType?> selectedStatusType = FilterType.active.obs;
  Rx<TextFieldState> sortByTypeState = TextFieldState().obs;
  Rx<SortBy> selectedSortByType = SortBy.nameBy.obs;

  RxBool isAscending = true.obs;
  String? get sortOrderType => isAscending.value ? 'asc' : 'desc';

  bool? get statusType => selectedStatusType.value == FilterType.any
      ? null
      : selectedStatusType.value == FilterType.active
          ? true
          : false;

  final Map<String, double> columnWidths = {
    'sno': 68,
    'type': double.nan,
    'edit': double.nan,
    'active': double.nan,
  };
  RxBool isUpdatingColumnWidth = false.obs;

  VendorTypesController(
    this._vendortypeUseCase,
  );

  @override
  void onInit() {
    super.onInit();
    popoverController = PopoverController();

    getVendorTypes();
  }

  Future<void> getVendorTypes() async {
    if (isFetchingVendorTypes.value) return;

    isFetchingVendorTypes.value = true;

    final DataResponse<VendorTypeData> response =
        await _vendortypeUseCase.getVendorTypes(
      isActive: statusType,
      sortBy: selectedSortByType.value.id,
      sortOrder: sortOrderType,
    );

    if (response.status.isNotSuccess) {
      isFetchingVendorTypes.value = false;
      isPermissionDenied.value = response.status.isPermissionDenied;
      if (isPermissionDenied.value) return;

      return Get.context?.showError(TrConstants.vendorTypes.tr,
          message: response.message ?? 'Try again');
    }

    isFetchingVendorTypes.value = false;
    vendorTypes.value = response.data?.items ?? [];
  }

  bool get isCreatingVendorTypeValid {
    if (isCreatingVendorType.value) return false;

    if (nameState.text.isEmpty) {
      nameState.error(TrConstants.vendorTypeCannotBeEmpty.tr);
      return false;
    }

    nameState.clearError();

    return true;
  }

  void createOrUpdateVendorType() {
    return isEdit.value ? updateVendorType() : createVendorType();
  }

  void createVendorType() async {
    if (!isCreatingVendorTypeValid) return;

    isCreatingVendorType(true);

    final DataResponse<VendorType> response =
        await _vendortypeUseCase.createVendorType(name: nameState.text);

    handleResponse(response);
  }

  void updateVendorType() async {
    if (selectedVendorType == null || !isCreatingVendorTypeValid) return;

    isCreatingVendorType(true);

    final DataResponse<VendorType> response =
        await _vendortypeUseCase.updateVendorType(
            name: nameState.text, id: selectedVendorType!.value.id);

    handleResponse(response);
  }

  void handleResponse(DataResponse<VendorType> response, {String? title}) {
    if (response.status.isNotSuccess) {
      isCreatingVendorType(false);
      isActivatingOrDeactivating(false);
      return Get.context?.showError(
          title ??
              (isEdit.value
                  ? TrConstants.updateVendorType.tr
                  : TrConstants.createVendorType.tr),
          message: response.message ?? '');
    }

    Get.context?.showSuccess(response.message ?? '');
    closeDrawer();
    clear();
    closeDialog();
    getVendorTypes();
  }

  void closeDialog() {
    if (Get.isDialogOpen == true) {
      Get.back();
    }
  }

  void selectVendorType(String id) {
    VendorType? vendorType = vendorTypes.firstWhereOrNull((e) => e.id == id);

    if (vendorType == null) return;

    openDrawer();
    setVendorType(vendorType);
  }

  void onActivateDeactivate(String id) async {
    VendorType? vendorType = vendorTypes.firstWhereOrNull((e) => e.id == id);

    if (vendorType == null) {
      isActivatingOrDeactivating.value = false;
      return;
    }
    Get.dialog(
      ActivateDeactivateVendorTypeDialog(
        name: vendorType.name ?? '',
        isActive: vendorType.isActive == true,
        onConfirm: () => activateOrDeactivate(vendorType),
      ),
    );
  }

  void activateOrDeactivate(VendorType vendorType) async {
    if (isActivatingOrDeactivating.value) return;

    isActivatingOrDeactivating.value = true;
    final DataResponse<VendorType> response = vendorType.isActive == true
        ? await _vendortypeUseCase.deactivateVendorType(vendorType.id)
        : await _vendortypeUseCase.activateVendorType(vendorType.id);

    handleResponse(response,
        title: vendorType.isActive == true
            ? TrConstants.deactivateVendorType.tr
            : TrConstants.activateVendorType.tr);
  }

  bool onColumnResizeUpdate(ColumnResizeUpdateDetails details) {
    if (details.width < AppSizes.tableColumnMinWidth) return false;

    isUpdatingColumnWidth.value = true;
    columnWidths[details.column.columnName] = details.width;
    isUpdatingColumnWidth.value = false;
    return true;
  }

  void setVendorType(VendorType vendorType) {
    isEdit(true);
    nameState.value.controller.text = vendorType.name ?? '';

    if (selectedVendorType != null) {
      selectedVendorType!(vendorType);
      return;
    }
    selectedVendorType = vendorType.obs;
  }

  void clear() {
    nameState.clear();
    isCreatingVendorType(false);
    isEdit(false);
    isActivatingOrDeactivating(false);
    selectedVendorType = null;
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
    getVendorTypes();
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

  void onChangedFilter(FilterType? value) {
    selectedStatusType.value = value;
  }

  void openEndDrawer() {
    if (scaffoldKey.currentState?.isEndDrawerOpen != true) {
      scaffoldKey.currentState?.openEndDrawer();
    }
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

  void onPopOverClose() {
    popoverController.close();
  }
}
