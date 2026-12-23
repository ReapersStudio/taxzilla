import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/presentation/controller/account_controller.dart';
import 'package:taxzilla_app/modules/document/domain/entities/document.dart';
import 'package:taxzilla_app/modules/document/domain/resources/document_type.dart';
import 'package:taxzilla_app/modules/document/domain/usecases/documents_usecase.dart';
import 'package:taxzilla_app/modules/document/presentation/controllers/create_document_controller.dart';
import 'package:taxzilla_app/modules/document/presentation/controllers/view_document_controller.dart';
import 'package:taxzilla_app/modules/document/presentation/pages/widget/dialog/create_document_dialog.dart';
import 'package:taxzilla_app/modules/document/presentation/pages/widget/dialog/create_folder_dialog.dart';
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_routes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class DocumentsController extends GetxController {
  final DocumentsUsecase _documentsUsecase;
  final DashboardController dashboardController;
  final CreateDocumentController _createDocumentController;
  final ViewDocumentController _viewDocumentController;
  final AccountController _accountController;

  RxString id = ''.obs;

  RxList<Document> documents = <Document>[].obs;
  RxList<Document> folders = <Document>[].obs;
  RxList<Document> files = <Document>[].obs;

  RxBool isFetchingDocuments = false.obs;
  RxBool isPermissionDenied = false.obs;

  Rx<Document>? selectedDocument;

  String get accountName =>
      _accountController.selectedAccount?.value.name ?? 'Documents';

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  DocumentsController(
    this._documentsUsecase,
    this.dashboardController,
    this._createDocumentController,
    this._viewDocumentController,
    this._accountController,
  );

  @override
  void onInit() {
    super.onInit();
    Uri currentRoute = Uri.parse(dashboardController.currentRoute.toString());
    List<String> parts = currentRoute.pathSegments;
    id.value = parts.last;

    getDocuments();
  }

  bool isValidObjectId(String id) {
    if (id.length != 24) return false;
    return RegExp(r'^[0-9a-fA-F]+$').hasMatch(id);
  }

  void getDocuments() async {
    if (isFetchingDocuments.value || !isValidObjectId(id.value)) return;

    isFetchingDocuments.value = true;

    final DataResponse<List<Document>> response =
        await _documentsUsecase.getDocuments(accountId: id.value);

    if (response.status.isNotSuccess) {
      isPermissionDenied.value = response.status.isPermissionDenied;
      if (isPermissionDenied.value) return;

      isFetchingDocuments.value = false;
      Get.context
          ?.showError(TrConstants.getDocuments.tr, message: response.message);
      return;
    }

    setDocs(response.data ?? []);
  }

  void setDocs(List<Document> data) {
    if (data.isEmpty) {
      isFetchingDocuments.value = false;
      return;
    }

    folders.value = data
        .where((e) => e.docType.toDocumentType() == DocumentType.folder)
        .toList();

    files.value = data
        .where((e) => e.docType.toDocumentType() == DocumentType.file)
        .toList();

    isFetchingDocuments.value = false;
  }

  void onTapDocument(Document document) {
    if (id.value.isEmpty) return;

    setSelectedDocument(document);

    if (document.docType.toDocumentType() == DocumentType.file) {
      _viewDocumentController.selectDocumentToView(document);
      if (Get.context?.isMobile ?? false) {
        Get.toNamed(
          '${AppRoutes.accounts}/${id.value}/documents/${document.id}/file',
          id: dashboardController.id,
        );
        return;
      }

      openEndDrawer();
      return;
    }

    Get.toNamed(
      '${AppRoutes.accounts}/${id.value}/documents/${document.id}',
      id: dashboardController.id,
    );
  }

  void setSelectedDocument(Document document) {
    if (selectedDocument == null) {
      selectedDocument = document.obs;
      return;
    }

    selectedDocument!.value = document;
  }

  void onCreateFile() {
    Get.dialog(CreateDocumentDialog(
      accountId: id.value,
      onRefresh: getDocuments,
    ));
  }

  void onCreateFolder() {
    Get.dialog(CreateFolderDialog(
      accountId: id.value,
      onRefresh: getDocuments,
    ));
  }

  void onLongPressDocument(Document document) {
    _createDocumentController.selectDocumentToEdit(document,
        accountId: id.value, onRefresh: getDocuments);
  }

  void openEndDrawer() {
    if (scaffoldKey.currentState?.isEndDrawerOpen != true) {
      scaffoldKey.currentState?.openEndDrawer();
    }
  }

  void closeEndDrawer() {
    if (scaffoldKey.currentState?.isEndDrawerOpen == true) {
      scaffoldKey.currentState?.closeEndDrawer();
    }
  }

  void clearDocument(bool isOpened) {
    if (!isOpened) _viewDocumentController.clear();
  }
}
