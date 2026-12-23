import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart' hide FilterType;
import 'package:taxzilla_app/modules/organizations/domain/resources/enum/filter_type.dart';
import 'package:taxzilla_app/modules/services/domain/entities/vertical.dart';
import 'package:taxzilla_app/modules/services/domain/usecases/vertical/vertical_usecase.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/vertical/widgets/activate_deactivate_verticals_dialog.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class VerticalController extends GetxController {
  final VerticalUsecase _verticalUsecase;

  RxList<Vertical> verticals = <Vertical>[].obs;
  RxBool isFetchingVerticals = false.obs;
  RxBool isPermissionDenied = false.obs;

  Rx<TextFieldState> nameState = TextFieldState().obs;
  RxBool isCreatingVertical = false.obs;

  Rx<Vertical>? selectedVertical;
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
    'edit': double.nan,
    'active': double.nan,
  };
  RxBool isUpdatingColumnWidth = false.obs;

  VerticalController(this._verticalUsecase);

  @override
  void onInit() {
    super.onInit();

    popoverController = PopoverController();
    getVerticals();
  }

  void getVerticals() async {
    if (isFetchingVerticals.value) return;

    isFetchingVerticals.value = true;

    final DataResponse<List<Vertical>> response =
        await _verticalUsecase.getVerticals(
      isActive: statusType,
      sortBy: selectedSortByType.value.id,
      sortOrder: sortOrderType,
    );

    if (response.status.isNotSuccess) {
      isFetchingVerticals.value = false;
      isPermissionDenied.value = response.status.isPermissionDenied;
      if (isPermissionDenied.value) return;

      return Get.context
          ?.showError(TrConstants.vertical.tr, message: response.message);
    }

    verticals.value = response.data ?? [];
    isFetchingVerticals.value = false;
  }

  bool get _isCreateVerticalValid {
    if (isCreatingVertical.value) return false;

    if (nameState.text.isEmpty) {
      nameState.error(TrConstants.verticalNameCannotBeEmpty.tr);
      return false;
    }
    nameState.clearError();

    return true;
  }

  void createOrUpdateVertical() {
    return isEdit.value ? updateVertical() : createVertical();
  }

  void createVertical() async {
    if (!_isCreateVerticalValid) return;

    isCreatingVertical(true);

    final DataResponse<Vertical> response =
        await _verticalUsecase.createVertical(name: nameState.text);

    handleResponse(response);
  }

  void updateVertical() async {
    if (selectedVertical == null || !_isCreateVerticalValid) return;

    isCreatingVertical(true);

    final DataResponse<Vertical> response = await _verticalUsecase
        .updateVertical(id: selectedVertical!.value.id, name: nameState.text);

    handleResponse(response);
  }

  void handleResponse(DataResponse<Vertical> response, {String? title}) {
    if (response.status.isNotSuccess) {
      isCreatingVertical(false);
      isActivatingOrDeactivating(false);
      return Get.context?.showError(
          title ??
              (isEdit.value
                  ? TrConstants.updateVertical.tr
                  : TrConstants.createVertical.tr),
          message: response.message ?? '');
    }

    Get.context?.showSuccess(response.message ?? '');
    closeDrawer();
    closeDialog();
    clear();
    getVerticals();
  }

  void closeDialog() {
    if (Get.isDialogOpen == true) {
      Get.back();
    }
  }

  void selectVertical(String verticalId) {
    Vertical? vertical = getVerticalFromId(verticalId);

    if (vertical == null) return;

    openDrawer();
    setVertical(vertical);
  }

  void onActivateDeactivate(String verticalId) async {
    Vertical? vertical = getVerticalFromId(verticalId);

    if (vertical == null) {
      isActivatingOrDeactivating.value = false;
      return;
    }
    Get.dialog(
      ActivateDeactivateVeticalsDialog(
        name: vertical.name ?? '',
        isActive: vertical.isActive == true,
        onConfirm: () => activateOrDeactivate(vertical),
      ),
    );
  }

  void activateOrDeactivate(Vertical vertical) async {
    if (isActivatingOrDeactivating.value) return;

    isActivatingOrDeactivating.value = true;
    final DataResponse<Vertical> response = vertical.isActive == true
        ? await _verticalUsecase.deactivateVertical(vertical.id)
        : await _verticalUsecase.activateVertical(vertical.id);

    handleResponse(response,
        title: vertical.isActive == true
            ? TrConstants.activateVertical.tr
            : TrConstants.activateVertical.tr);
  }

  Vertical? getVerticalFromId(String id) {
    if (verticals.any((e) => e.id == id)) {
      return verticals.firstWhereOrNull((e) => e.id == id);
    }

    return null;
  }

  void setVertical(Vertical vertical) {
    isEdit(true);
    nameState.value.controller.text = vertical.name ?? '';

    if (selectedVertical != null) {
      selectedVertical!(vertical);
      return;
    }

    selectedVertical = vertical.obs;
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
    getVerticals();
  }

  void onChangedFilter(FilterType? value) {
    selectedStatusType.value = value;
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
    isFetchingVerticals(false);
    isCreatingVertical(false);
    isActivatingOrDeactivating(false);
    isEdit(false);
    selectedVertical = null;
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
