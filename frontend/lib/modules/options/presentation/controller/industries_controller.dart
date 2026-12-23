import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart' hide FilterType;
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';
import 'package:taxzilla_app/modules/options/domain/entities/industry.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/industry/industry_usecase.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/industry/widgets/industry/activate_deactivate_industries_dialog.dart';
import 'package:taxzilla_app/modules/organizations/domain/resources/enum/filter_type.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_routes.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class IndustriesController extends GetxController {
  final IndustryUsecase _industryUsecase;
  final DashboardController _dashboardController;

  RxList<Industry> industries = <Industry>[].obs;
  RxBool isFetchingIndustries = false.obs;
  RxBool isPermissionDenied = false.obs;

  Rx<TextFieldState> nameState = TextFieldState().obs;
  RxBool isCreatingIndustry = false.obs;

  Rx<Industry>? selectedIndustry;
  RxBool isEdit = false.obs;

  RxBool isActivatingOrDeactivating = false.obs;

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  late PopoverController popoverController = PopoverController();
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

  IndustriesController(this._industryUsecase, this._dashboardController);

  @override
  void onInit() {
    super.onInit();

    getIndustries();
  }

  void getIndustries() async {
    if (isFetchingIndustries.value) return;

    isFetchingIndustries.value = true;

    final DataResponse<List<Industry>> response =
        await _industryUsecase.getIndustries(
      isActive: statusType,
      sortBy: selectedSortByType.value.id,
      sortOrder: sortOrderType,
    );

    if (response.status.isNotSuccess) {
      isFetchingIndustries.value = false;
      isPermissionDenied.value = response.status.isPermissionDenied;
      if (isPermissionDenied.value) return;

      return Get.context
          ?.showError(TrConstants.industry.tr, message: response.message);
    }

    industries.value = response.data ?? [];
    isFetchingIndustries.value = false;
  }

  bool get _isCreateIndustryValid {
    if (isCreatingIndustry.value) return false;

    if (nameState.text.isEmpty) {
      nameState.error(TrConstants.industryNameCannotBeEmpty.tr);
      return false;
    }
    nameState.clearError();

    return true;
  }

  void createOrUpdateIndustry() {
    return isEdit.value ? updateIndustry() : createIndustry();
  }

  void createIndustry() async {
    if (!_isCreateIndustryValid) return;

    isCreatingIndustry(true);

    final DataResponse<Industry> response =
        await _industryUsecase.createIndustry(name: nameState.text);

    handleResponse(response);
  }

  void updateIndustry() async {
    if (selectedIndustry == null || !_isCreateIndustryValid) return;

    isCreatingIndustry(true);

    final DataResponse<Industry> response = await _industryUsecase
        .updateIndustry(id: selectedIndustry!.value.id, name: nameState.text);

    handleResponse(response);
  }

  void handleResponse(DataResponse<Industry> response, {String? title}) {
    if (response.status.isNotSuccess) {
      isCreatingIndustry(false);
      isActivatingOrDeactivating(false);
      return Get.context?.showError(
          title ??
              (isEdit.value
                  ? TrConstants.updateIndustry.tr
                  : TrConstants.createIndustry.tr),
          message: response.message ?? '');
    }

    Get.context?.showSuccess(response.message ?? '');
    closeDrawer();
    closeDialog();
    clear();
    getIndustries();
  }

  void closeDialog() {
    if (Get.isDialogOpen == true) {
      Get.back();
    }
  }

  void selectIndustry(String industryId) {
    Industry? industry = getIndustryFromId(industryId);

    if (industry == null) return;

    openDrawer();
    setIndustry(industry);
  }

  void onActivateDeactivate(String industryId) {
    Industry? industry = getIndustryFromId(industryId);

    if (industry == null) {
      isActivatingOrDeactivating.value = false;
      return;
    }
    Get.dialog(ActivateDeactivateIndustriesDialog(
      name: industry.name ?? '',
      isActive: industry.isActive == true,
      onConfirm: () => activateOrDeactivate(industry),
    ));
  }

  void activateOrDeactivate(Industry industry) async {
    if (isActivatingOrDeactivating.value) return;

    isActivatingOrDeactivating.value = true;

    final DataResponse<Industry> response = industry.isActive == true
        ? await _industryUsecase.deactivateIndustry(industry.id)
        : await _industryUsecase.activateIndustry(industry.id);

    handleResponse(response,
        title: industry.isActive == true
            ? TrConstants.deactivateIndustry.tr
            : TrConstants.activateIndustry.tr);
  }

  Industry? getIndustryFromId(String id) {
    if (industries.any((e) => e.id == id)) {
      return industries.firstWhereOrNull((e) => e.id == id);
    }

    return null;
  }

  void setIndustry(Industry industry) {
    isEdit(true);
    nameState.value.controller.text = industry.name ?? '';

    if (selectedIndustry != null) {
      selectedIndustry!(industry);
      return;
    }

    selectedIndustry = industry.obs;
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
    isFetchingIndustries(false);
    isCreatingIndustry(false);
    isActivatingOrDeactivating(false);
    isEdit(false);
    selectedIndustry = null;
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
    getIndustries();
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

  void onPopOverClose() {
    popoverController.close();
  }

  void openIndustry(int index) {
    Get.toNamed(
      '${AppRoutes.industries}/${industries[index].id}',
      id: _dashboardController.id,
    );
  }

  bool onColumnResizeUpdate(ColumnResizeUpdateDetails details) {
    if (details.width < AppSizes.tableColumnMinWidth) return false;

    isUpdatingColumnWidth.value = true;
    columnWidths[details.column.columnName] = details.width;

    isUpdatingColumnWidth.value = false;

    return true;
  }
}
