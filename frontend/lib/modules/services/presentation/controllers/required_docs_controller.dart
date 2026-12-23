import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';
import 'package:taxzilla_app/modules/options/domain/entities/doc_type.dart';
import 'package:taxzilla_app/modules/services/domain/entities/required_docs/required_doc.dart';
import 'package:taxzilla_app/modules/services/domain/entities/required_docs/required_docs_data.dart';
import 'package:taxzilla_app/modules/services/domain/usecases/required_docs/required_docs_usecase.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/required_documents/widget/remove_required_doc_alert.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/required_documents/widget/required_doc_edit_layout.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/extension_for_table.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class RequiredDocsController extends GetxController {
  final RequiredDocsUsecase _requiredDocsUsecase;
  final DashboardController _dashboardController;

  RxString serviceId = ''.obs;

  RxList<RequiredDoc> requiredDocs = <RequiredDoc>[].obs;
  RxBool isFetchingRequiredDocs = false.obs;
  RxBool isInitializing = false.obs;
  RxBool isPermissionDenied = false.obs;

  RxInt limit = 10.obs;
  RxInt page = 1.obs;
  RxInt total = 10.obs;
  RxInt totalPage = 1.obs;

  RxBool isSearch = false.obs;
  RxInt searchPage = 1.obs;
  RxInt searchTotal = 10.obs;
  RxInt searchTotalPage = 1.obs;

  Rx<TextFieldState> docTypeState = TextFieldState().obs;
  Rx<TextFieldState> noteState = TextFieldState().obs;
  Rx<DocType>? selectedDocType;
  RxBool isMandatory = false.obs;

  PopoverController popoverController = PopoverController();

  String getIndexValue(int index) {
    return (index, isSearch.value ? searchPage.value : page.value, limit.value)
        .getCurrentIndex;
  }

  final Map<String, double> columnWidths = {
    'sno': 72,
    'docType': double.nan,
    'note': double.nan,
    'mandatory': double.nan,
    'edit': 96,
    'delete': 96,
  };
  RxBool isUpdatingColumnWidth = false.obs;

  RxBool isAddOrUpdateRequiredDoc = false.obs;

  Rx<RequiredDoc>? selectedRequiredDoc;
  RxBool isEdit = false.obs;
  RxBool isAdd = false.obs;

  RxBool isRemoving = false.obs;

// late PopoverController popoverController;

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  RequiredDocsController(
    this._requiredDocsUsecase,
    this._dashboardController,
  );

  @override
  void onInit() {
    super.onInit();
    Uri currentRoute = Uri.parse(_dashboardController.currentRoute.toString());
    serviceId.value = currentRoute.pathSegments.last;

    popoverController = PopoverController();

    if (isValidObjectId(serviceId.value)) {
      getRequiredDocs();
    }
  }

  bool isValidObjectId(String id) {
    if (id.length != 24) return false;
    return RegExp(r'^[0-9a-fA-F]+$').hasMatch(id);
  }

  Future<void> getRequiredDocs() async {
    if (isFetchingRequiredDocs.value) return;

    isFetchingRequiredDocs.value = true;

    final DataResponse<RequiredDocsData> response =
        await _requiredDocsUsecase.getRequiredDocs(serviceId.value);

    if (response.status.isNotSuccess) {
      isFetchingRequiredDocs.value = false;
      isPermissionDenied.value = response.status.isPermissionDenied;
      if (isPermissionDenied.value) return;

      return Get.context?.showError(response.message ?? 'Try again');
    }

    isFetchingRequiredDocs.value = false;
    requiredDocs.value = response.data?.documents ?? [];
  }

  bool get isAddingRequiredDocValid {
    if (isAddOrUpdateRequiredDoc.value) return false;

    if (selectedDocType == null) {
      docTypeState.error(TrConstants.docTypeCannotBeEmpty.tr);
      return false;
    }
    docTypeState.clearError();

    return true;
  }

  void addOrUpdateRequiredDoc() {
    return isEdit.value ? updateRequiredDoc() : addRequiredDoc();
  }

  void addRequiredDoc() async {
    if (!isAddingRequiredDocValid) return;

    isAddOrUpdateRequiredDoc(true);

    final DataResponse<RequiredDocsData> response =
        await _requiredDocsUsecase.addRequiredDoc(
      serviceId.value,
      docType: selectedDocType!.value.id,
      isMandatory: isMandatory.value,
      note: noteState.text,
    );

    handleResponse(response);
  }

  void updateRequiredDoc() async {
    if (selectedRequiredDoc == null || !isAddingRequiredDocValid) return;

    isAddOrUpdateRequiredDoc(true);

    final DataResponse<RequiredDocsData> response =
        await _requiredDocsUsecase.updateRequiredDoc(
      serviceId.value,
      docType: selectedDocType!.value.id,
      isMandatory: isMandatory.value,
      note: noteState.text,
    );

    handleResponse(response);
  }

  void handleResponse(DataResponse<RequiredDocsData> response) {
    if (response.status.isNotSuccess) {
      isAddOrUpdateRequiredDoc.value = false;
      return Get.context?.showError(response.message ?? '');
    }

    Get.context?.showSuccess(response.message ?? '');
    clear();
    closeDialog();
    getRequiredDocs();
  }

  void closeDialog() {
    if (Get.isDialogOpen == true) Get.back();
  }

  void onSelectDocType(DocType? docType) {
    if (docType == null) return;

    isInitializing.value = true;
    if (selectedDocType == null) {
      selectedDocType = docType.obs;
      isInitializing.value = false;
      return;
    }
    selectedDocType!.value = docType;
    isInitializing.value = false;
  }

  void onClear() {
    clear();
    Get.back();
  }

  void clear() {
    docTypeState.clear();
    noteState.clear();

    isAddOrUpdateRequiredDoc.value = false;
    isEdit.value = false;
    isAdd.value = false;
    isMandatory.value = false;

    selectedDocType = null;
  }

  void onChangedMandatory(bool value) {
    isMandatory.value = value;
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

  void onAdd() {
    clear();

    isAdd.value = true;
    Get.dialog(const RequiredDocEditLayout());
  }

  void onEdit(String? id) {
    final doc = requiredDocs.firstWhereOrNull((e) => e.docType?.id == id);
    if (doc == null) return;
    Get.dialog(const RequiredDocEditLayout());

    isEdit.value = true;
    isInitializing.value = true;
    Future.delayed(1.seconds, () => setRequiredDoc(doc));
  }

  void setRequiredDoc(RequiredDoc doc) {
    noteState.value.controller.text = doc.note ?? '';
    isMandatory.value = doc.isMandatory ?? false;
    onSelectDocType(doc.docType);
    isInitializing.value = false;
    if (selectedRequiredDoc == null) {
      selectedRequiredDoc = doc.obs;
      return;
    }
    selectedRequiredDoc!.value = doc;
  }

  void onDeleteDoc(String? id) {
    final doc = requiredDocs.firstWhereOrNull((e) => e.docType?.id == id);
    if (doc == null) return;

    Get.dialog(RemoveRequiredDocAlert(
      name: doc.docType?.name ?? '',
      onDelete: () => removeDoc(doc.docType?.id),
    ));
  }

  void removeDoc(String? id) async {
    if (id == null) {
      return Get.context?.showError('No document found');
    }

    if (isRemoving.value) return;

    isRemoving.value = true;

    final response =
        await _requiredDocsUsecase.deleteRequiredDoc(serviceId.value, id);

    if (response.status.isNotSuccess) {
      isRemoving.value = false;
      return Get.context?.showError(response.message ?? '');
    }

    isRemoving.value = false;

    Get.context?.showSuccess(response.message ?? '');
    closeDialog();
    getRequiredDocs();
  }

  bool onColumnResizeUpdate(ColumnResizeUpdateDetails details) {
    if (details.width < AppSizes.tableColumnMinWidth) return false;

    isUpdatingColumnWidth.value = true;
    columnWidths[details.column.columnName] = details.width;

    isUpdatingColumnWidth.value = false;

    return true;
  }
}
