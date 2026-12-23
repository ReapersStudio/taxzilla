import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart' hide FilterType;
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/designation.dart';
import 'package:taxzilla_app/modules/organizations/domain/resources/enum/filter_type.dart';
import 'package:taxzilla_app/modules/organizations/domain/usecases/designations/designations_usecase.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/designations/widgets/activate_deactivate_designation_dialog.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_routes.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class DesignationsController extends GetxController {
  final DesignationsUsecase _designationsUsecase;
  final DashboardController _dashboardController;
  final EventService _eventService;

  RxList<Designation> designations = <Designation>[].obs;
  RxBool isFetchingDesignations = false.obs;
  RxBool isPermissionDenied = false.obs;

  Rx<TextFieldState> nameState = TextFieldState().obs;
  RxBool isCreatingDesignation = false.obs;

  RxBool isEdit = false.obs;
  Rx<Designation>? selectedDesignation;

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
    'totalEmployees': double.nan,
    'edit': double.nan,
    'active': double.nan,
  };
  RxBool isUpdatingColumnWidth = false.obs;

  DesignationsController(
    this._designationsUsecase,
    this._dashboardController,
    this._eventService,
  );

  @override
  void onInit() {
    super.onInit();
    popoverController = PopoverController();

    _eventService.listenEvent(
        AppEvents.designationUpdated, () => getDesignations());

    getDesignations();
  }

  Future<void> getDesignations() async {
    if (isFetchingDesignations.value) return;

    isFetchingDesignations.value = true;

    final DataResponse<List<Designation>> response =
        await _designationsUsecase.getDesignations(
      isActive: statusType,
      sortBy: selectedSortByType.value.id,
      sortOrder: sortOrderType,
    );

    if (response.status.isNotSuccess) {
      isFetchingDesignations.value = false;
      isPermissionDenied.value = response.status.isPermissionDenied;
      if (isPermissionDenied.value) return;

      return Get.context?.showError(TrConstants.designation.tr,
          message: response.message ?? 'Try again');
    }

    isFetchingDesignations.value = false;
    designations.value = response.data ?? [];
  }

  bool get isCreatingDesignationValid {
    if (isCreatingDesignation.value) return false;

    if (nameState.text.isEmpty) {
      nameState.error(TrConstants.designationNameCannotBeEmpty.tr);
      return false;
    }
    nameState.clearError();

    return true;
  }

  void createOrUpdateDesignation() {
    return isEdit.value ? updateDesignation() : createDesignation();
  }

  void createDesignation() async {
    if (!isCreatingDesignationValid) return;

    isCreatingDesignation(true);

    final DataResponse<Designation> response =
        await _designationsUsecase.createDesignation(name: nameState.text);

    handleResponse(response);
  }

  void updateDesignation() async {
    if (selectedDesignation == null || !isCreatingDesignationValid) return;

    isCreatingDesignation(true);

    final DataResponse<Designation> response =
        await _designationsUsecase.updateDesignation(
            id: selectedDesignation!.value.id, name: nameState.text);

    handleResponse(response);
  }

  void handleResponse(DataResponse<Designation> response, {String? title}) {
    if (response.status.isNotSuccess) {
      isCreatingDesignation(false);
      isActivatingOrDeactivating(false);
      return Get.context?.showError(
          title ??
              (isEdit.value
                  ? TrConstants.updateDesignation.tr
                  : TrConstants.createDesignation.tr),
          message: response.message ?? '');
    }

    Get.context?.showSuccess(response.message ?? '');
    closeDrawer();
    closeDialog();
    clear();
    getDesignations();
  }

  void closeDialog() {
    if (Get.isDialogOpen == true) {
      Get.back();
    }
  }

  void selectDesignation(String designationId) {
    Designation? designation = getDesignationFromId(designationId);

    if (designation == null) return;

    openDrawer();
    setDesignation(designation);
  }

  void onActivateDeactivate(String designationId) async {
    Designation? designation = getDesignationFromId(designationId);

    if (designation == null) {
      isActivatingOrDeactivating.value = false;
      return;
    }
    Get.dialog(
      ActivateDeactivateDesignationDialog(
        name: designation.name ?? '',
        isActive: designation.isActive == true,
        onConfirm: () => activateOrDeactivate(designation),
      ),
    );
  }

  void activateOrDeactivate(Designation designation) async {
    if (isActivatingOrDeactivating.value) return;

    isActivatingOrDeactivating.value = true;
    final DataResponse<Designation> response = designation.isActive == true
        ? await _designationsUsecase.deactivateDesignation(designation.id)
        : await _designationsUsecase.activateDesignation(designation.id);

    handleResponse(response,
        title: designation.isActive == true
            ? TrConstants.deactivateDesignation.tr
            : TrConstants.activateDesignation.tr);
  }

  Designation? getDesignationFromId(String id) {
    if (designations.any((e) => e.id == id)) {
      return designations.firstWhereOrNull((e) => e.id == id);
    }

    return null;
  }

  void setDesignation(Designation designation) {
    isEdit(true);
    nameState.value.controller.text = designation.name ?? '';

    if (selectedDesignation != null) {
      selectedDesignation!(designation);
      return;
    }

    selectedDesignation = designation.obs;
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
    isCreatingDesignation(false);
    isEdit(false);
    isActivatingOrDeactivating(false);
    selectedDesignation = null;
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
    getDesignations();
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

  bool onColumnResizeUpdate(ColumnResizeUpdateDetails details) {
    if (details.width < AppSizes.tableColumnMinWidth) return false;

    isUpdatingColumnWidth.value = true;
    columnWidths[details.column.columnName] = details.width;

    isUpdatingColumnWidth.value = false;

    return true;
  }

  void openDesignation(int index) {
    String id = designations[index].id;

    Get.toNamed(
      '${AppRoutes.designations}/$id',
      id: _dashboardController.id,
    );
  }
}
