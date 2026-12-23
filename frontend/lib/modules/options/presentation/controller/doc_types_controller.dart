import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart' hide FilterType;
import 'package:taxzilla_app/modules/document/presentation/controllers/view_document_controller.dart';
import 'package:taxzilla_app/modules/options/domain/entities/doc_type.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/doc_type/doc_type_usecase.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/doc_types/widgets/activate_deactivate_doc_type_dialog.dart';
import 'package:taxzilla_app/modules/organizations/domain/resources/enum/filter_type.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class DocTypesController extends GetxController {
  final DocTypeUsecase _docTypeUsecase;
  final ViewDocumentController _viewDocumentController;

  late PopoverController popoverController;

  RxList<DocType> docTypes = <DocType>[].obs;
  RxBool isFetchingDocTypes = false.obs;
  RxBool isPermissionDenied = false.obs;

  Rx<TextFieldState> nameState = TextFieldState().obs;
  RxBool isCreatingDocType = false.obs;

  Rx<DocType>? selectedDocType;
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
    'speciman': double.nan,
    'edit': double.nan,
    'active': double.nan,
  };
  RxBool isUpdatingColumnWidth = false.obs;

  RxBool isDocumentPopOver = false.obs;

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  DocTypesController(
    this._docTypeUsecase,
    this._viewDocumentController,
  );

  @override
  void onInit() {
    super.onInit();
    popoverController = PopoverController();

    getDocTypes();
  }

  Future<void> getDocTypes() async {
    if (isFetchingDocTypes.value) return;

    isFetchingDocTypes.value = true;

    final DataResponse<List<DocType>> response =
        await _docTypeUsecase.getDocTypes(
      isActive: statusType,
      sortBy: selectedSortByType.value.id,
      sortOrder: sortOrderType,
    );

    if (response.status.isNotSuccess) {
      isFetchingDocTypes.value = false;
      isPermissionDenied.value = response.status.isPermissionDenied;
      if (isPermissionDenied.value) return;

      return Get.context?.showError(TrConstants.docTypes.tr,
          message: response.message ?? 'Try again');
    }

    isFetchingDocTypes.value = false;
    docTypes.value = response.data ?? [];
  }

  bool get isCreatingDocTypeValid {
    if (isCreatingDocType.value) return false;

    if (nameState.text.isEmpty) {
      nameState.error(TrConstants.nameCannotBeEmpty.tr);
      return false;
    }

    nameState.clearError();

    return true;
  }

  void createOrUpdateDocType() {
    return isEdit.value ? updateDocType() : createDocType();
  }

  void createDocType() async {
    if (!isCreatingDocTypeValid) return;

    isCreatingDocType(true);

    final DataResponse<DocType> response =
        await _docTypeUsecase.createDocType(name: nameState.text);

    handleResponse(response);
  }

  void updateDocType() async {
    if (selectedDocType == null || !isCreatingDocTypeValid) return;

    isCreatingDocType(true);

    final DataResponse<DocType> response = await _docTypeUsecase.updateDocType(
        name: nameState.text, id: selectedDocType!.value.id);

    handleResponse(response);
  }

  void handleResponse(DataResponse<DocType> response) {
    if (response.status.isNotSuccess) {
      isCreatingDocType(false);
      isActivatingOrDeactivating(false);
      return Get.context?.showError(response.message ?? '');
    }

    Get.context?.showSuccess(response.message ?? '');
    closeDrawer();
    clear();
    closeDialog();
    getDocTypes();
  }

  void closeDialog() {
    if (Get.isDialogOpen == true) {
      Get.back();
    }
  }

  void selectDocType(String docTypeId) {
    DocType? docType = docTypes.firstWhereOrNull((e) => e.id == docTypeId);

    if (docType == null) return;

    openDrawer();
    setDocType(docType);
  }

  void onActivateDeactivate(String docTypeId) async {
    DocType? docType = docTypes.firstWhereOrNull((e) => e.id == docTypeId);

    if (docType == null) {
      isActivatingOrDeactivating.value = false;
      return;
    }

    Get.dialog(
      ActivateDeactivateDocTypeDialog(
        name: docType.name ?? '',
        isActive: docType.isActive == true,
        onConfirm: () => activateOrDeactivate(docType),
      ),
    );
  }

  void activateOrDeactivate(DocType docType) async {
    if (isActivatingOrDeactivating.value) return;

    isActivatingOrDeactivating.value = true;
    final DataResponse<DocType> response = docType.isActive == true
        ? await _docTypeUsecase.deactivateDocType(docType.id)
        : await _docTypeUsecase.activateDocType(docType.id);

    handleResponse(response);
  }

  bool onColumnResizeUpdate(ColumnResizeUpdateDetails details) {
    if (details.width < AppSizes.tableColumnMinWidth) return false;

    isUpdatingColumnWidth.value = true;
    columnWidths[details.column.columnName] = details.width;
    isUpdatingColumnWidth.value = false;
    return true;
  }

  void setDocType(DocType docType) {
    isEdit(true);
    nameState.value.controller.text = docType.name ?? '';

    if (selectedDocType != null) {
      selectedDocType!(docType);
      return;
    }
    selectedDocType = docType.obs;
  }

  void clear() {
    nameState.clear();
    isCreatingDocType(false);
    isEdit(false);
    isActivatingOrDeactivating(false);
    selectedDocType = null;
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
    isAscending.toggle();
  }

  void onFilter() {
    onPopOverClose();
    getDocTypes();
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

  void openDocument(String id) async {
    await _viewDocumentController.getDocumentById(id);

    isDocumentPopOver.value = true;
    popoverController.show();
  }

  void openFilter() {
    if (isPermissionDenied.value) return;

    isDocumentPopOver.value = false;
    popoverController.show();
  }
}
