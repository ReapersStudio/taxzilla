import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart' hide FilterType;
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';
import 'package:taxzilla_app/modules/options/domain/entities/industry.dart';
import 'package:taxzilla_app/modules/options/domain/entities/sub_industry.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/industry/industry_usecase.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/sub_industry/sub_industry_usecase.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/industry/widgets/sub_industry/activate_deactivate_sub_industries_dialog.dart';
import 'package:taxzilla_app/modules/organizations/domain/resources/enum/filter_type.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class IndustryDetailController extends GetxController {
  final IndustryUsecase _industryUsecase;
  final SubIndustryUsecase _subIndustryUsecase;
  final DashboardController _dashboardController;

  RxList<SubIndustry> subIndustries = <SubIndustry>[].obs;
  RxBool isFetchingSubIndustries = false.obs;
  RxBool isPermissionDenied = false.obs;

  RxString industryId = ''.obs;
  RxBool isFetchingIndustry = false.obs;

  Rx<TextFieldState> nameState = TextFieldState().obs;
  Rx<TextFieldState> industryState = TextFieldState().obs;
  Rx<Industry>? selectedIndustry;
  RxBool isCreatingSubIndustry = false.obs;

  Rx<SubIndustry>? selectedSubIndustry;
  RxBool isEdit = false.obs;

  RxBool isActivatingOrDeactivating = false.obs;

  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  RxList<Industry> selectedIndustriesData = <Industry>[].obs;
  Rx<TextFieldState> industriesFilterState = TextFieldState().obs;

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
    'industry': double.nan,
    'edit': double.nan,
    'active': double.nan,
  };
  RxBool isUpdatingColumnWidth = false.obs;

  IndustryDetailController(
    this._subIndustryUsecase,
    this._dashboardController,
    this._industryUsecase,
  );

  @override
  void onInit() {
    super.onInit();
    Uri currentRoute = Uri.parse(_dashboardController.currentRoute.toString());
    industryId.value = currentRoute.pathSegments.last;

    getIndustryById();
    popoverController = PopoverController();
  }

  bool isValidObjectId(String id) {
    if (id.length != 24) return false;
    return RegExp(r'^[0-9a-fA-F]+$').hasMatch(id);
  }

  void getIndustryById() async {
    if (isFetchingIndustry.value || !isValidObjectId(industryId.value)) return;

    isFetchingIndustry.value = true;

    final DataResponse<Industry> response =
        await _industryUsecase.getIndustryDetailsById(industryId.value);

    if (response.status.isNotSuccess) {
      isFetchingIndustry.value = false;
      return Get.context
          ?.showError(TrConstants.industry.tr, message: response.message);
    }

    setIndustryDetail(response.data);
    isFetchingIndustry.value = false;
    getSubIndustries();
  }

  void setIndustryDetail(Industry? data) {
    if (data == null) return;

    if (selectedIndustry == null) {
      selectedIndustry = data.obs;
      return;
    }

    selectedIndustry!.value = data;
  }

  void getSubIndustries() async {
    if (isFetchingSubIndustries.value || !isValidObjectId(industryId.value)) {
      return;
    }

    isFetchingSubIndustries.value = true;

    final DataResponse<List<SubIndustry>> response =
        await _subIndustryUsecase.getSubIndustries(
      industries: industryId.isEmpty ? null : [industryId.value],
      isActive: statusType,
      sortBy: selectedSortByType.value.id,
      sortOrder: sortOrderType,
    );

    if (response.status.isNotSuccess) {
      isFetchingSubIndustries.value = false;
      isPermissionDenied.value = response.status.isPermissionDenied;
      if (isPermissionDenied.value) return;

      return Get.context
          ?.showError(TrConstants.industry.tr, message: response.message);
    }

    subIndustries.value = response.data ?? [];
    isFetchingSubIndustries.value = false;
  }

  bool get _isCreateSubIndustryValid {
    if (isCreatingSubIndustry.value) return false;

    if (nameState.text.isEmpty) {
      nameState.error(TrConstants.subIndustryNameCannotBeEmpty.tr);
      return false;
    }
    nameState.clearError();

    if (selectedIndustry == null) {
      industryState.error(TrConstants.industryNameCannotBeEmpty.tr);
      return false;
    }
    industryState.clearError();

    return true;
  }

  void createOrUpdateSubIndustry() {
    return isEdit.value ? updateSubIndustry() : createSubIndustry();
  }

  void createSubIndustry() async {
    if (!_isCreateSubIndustryValid) return;

    isCreatingSubIndustry(true);

    final DataResponse response = await _subIndustryUsecase.createSubIndustry(
      name: nameState.text,
      industry: selectedIndustry!.value.id,
    );

    handleResponse(response);
  }

  void updateSubIndustry() async {
    if (selectedSubIndustry == null || !_isCreateSubIndustryValid) return;

    isCreatingSubIndustry(true);

    final DataResponse response = await _subIndustryUsecase.updateSubIndustry(
      id: selectedSubIndustry!.value.id,
      name: nameState.text,
      industry: selectedIndustry!.value.id,
    );

    handleResponse(response);
  }

  void handleResponse(DataResponse response, {String? title}) {
    if (response.status.isNotSuccess) {
      isCreatingSubIndustry(false);
      isActivatingOrDeactivating(false);
      return Get.context?.showError(
          title ??
              (isEdit.value
                  ? TrConstants.updateSubIndustry.tr
                  : TrConstants.createSubIndustry.tr),
          message: response.message ?? '');
    }

    Get.context?.showSuccess(response.message ?? '');
    closeDrawer();
    closeDialog();
    clear();
    getSubIndustries();
  }

  void closeDialog() {
    if (Get.isDialogOpen == true) {
      Get.back();
    }
  }

  void selectSubIndustry(String subIndustryId) {
    SubIndustry? subIndustry = getSubIndustryFromId(subIndustryId);

    if (subIndustry == null) return;

    openDrawer();
    setSubIndustry(subIndustry);
  }

  void onActivateDeactivate(String subIndustryId) async {
    SubIndustry? industry = getSubIndustryFromId(subIndustryId);

    if (industry == null) {
      isActivatingOrDeactivating.value = false;
      return;
    }
    Get.dialog(ActivateDeactivateSubIndustriesDialog(
      isActive: industry.isActive == true,
      name: industry.name ?? '',
      onConfirm: () => activateOrDeactivate(industry),
    ));
  }

  void activateOrDeactivate(SubIndustry industry) async {
    if (isActivatingOrDeactivating.value) return;
    isActivatingOrDeactivating.value = true;
    final DataResponse response = industry.isActive == true
        ? await _subIndustryUsecase.deactivateSubIndustry(industry.id)
        : await _subIndustryUsecase.activateSubIndustry(industry.id);

    handleResponse(response,
        title: industry.isActive == true
            ? TrConstants.deactivateIndustry.tr
            : TrConstants.activateIndustry.tr);
  }

  SubIndustry? getSubIndustryFromId(String id) {
    if (subIndustries.any((e) => e.id == id)) {
      return subIndustries.firstWhereOrNull((e) => e.id == id);
    }

    return null;
  }

  void setSubIndustry(SubIndustry subIndustry) {
    isEdit(true);
    nameState.value.controller.text = subIndustry.name ?? '';

    if (selectedSubIndustry != null) {
      selectedSubIndustry!(subIndustry);
      return;
    }

    selectedSubIndustry = subIndustry.obs;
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
    industryState.clear();
    isFetchingSubIndustries(false);
    isCreatingSubIndustry(false);
    isActivatingOrDeactivating(false);
    isEdit(false);
    selectedSubIndustry = null;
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

  void onChangeIndustries(Industry? industry) {
    if (industry == null) return;

    if (selectedIndustriesData.any((e) => e.id == industry.id)) {
      selectedIndustriesData.removeWhere((e) => e.id == industry.id);
    } else {
      selectedIndustriesData.add(industry);
    }

    industriesFilterState.clear();
  }

  void onFilter() {
    onPopOverClose();
    getSubIndustries();
  }

  void onFilterClear() {
    if (selectedIndustriesData.isNotEmpty ||
        selectedStatusType.value != FilterType.active ||
        selectedSortByType.value != SortBy.nameBy ||
        !isAscending.value) {
      selectedIndustriesData.clear();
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
