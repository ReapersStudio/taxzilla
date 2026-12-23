import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/document/domain/entities/document.dart';
import 'package:taxzilla_app/modules/document/domain/entities/documents_of_parent.dart';
import 'package:taxzilla_app/modules/document/domain/resources/document_type.dart';
import 'package:taxzilla_app/modules/document/domain/usecases/documents_usecase.dart';
import 'package:taxzilla_app/modules/document/presentation/controllers/create_document_controller.dart';
import 'package:taxzilla_app/modules/document/presentation/controllers/documents_controller.dart';
import 'package:taxzilla_app/modules/document/presentation/controllers/view_document_controller.dart';
import 'package:taxzilla_app/modules/document/presentation/pages/widget/dialog/create_document_dialog.dart';
import 'package:taxzilla_app/modules/document/presentation/pages/widget/dialog/create_file_dialog.dart';
import 'package:taxzilla_app/modules/document/presentation/pages/widget/dialog/create_folder_dialog.dart';
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_routes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class FolderController extends GetxController {
  final DocumentsUsecase _documentsUsecase;
  final DashboardController _dashboardController;
  final DocumentsController _documentsController;
  final CreateDocumentController _createDocumentController;
  final ViewDocumentController _viewDocumentController;

  RxList<DocumentsOfParent> documents = <DocumentsOfParent>[].obs;
  RxList<Document> folders = <Document>[].obs;
  RxList<Document> files = <Document>[].obs;
  RxBool isFetchingDocuments = false.obs;
  RxBool isPermissionDenied = false.obs;

  RxBool isDownloading = false.obs;

  Rx<TextFieldState> nameState = TextFieldState().obs;
  Rx<TextFieldState> descriptionState = TextFieldState().obs;
  Rx<TextFieldState> fileState = TextFieldState().obs;

  RxBool isCreatingFolder = false.obs;
  RxBool isCreatingOrUpdatingFile = false.obs;

  Rx<Document>? selectedDocument;

  RxString accountId = ''.obs;

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  RxList<Document> previousFolders = <Document>[].obs;

  String get folderName => previousFolders.length <= 1
      ? _documentsController.selectedDocument?.value.name ?? 'Folder'
      : previousFolders.last.name ?? 'Folder';

  FolderController(
    this._documentsController,
    this._dashboardController,
    this._createDocumentController,
    this._viewDocumentController,
    this._documentsUsecase,
  );

  @override
  void onInit() {
    super.onInit();
    Uri currentRoute = Uri.parse(_dashboardController.currentRoute.toString());
    final id = currentRoute.pathSegments.last;

    accountId.value =
        currentRoute.pathSegments[currentRoute.pathSegments.length - 3];

    previousFolders.add(Document(id: id));
    getDocuments();
  }

  bool isValidObjectId(String id) {
    if (id.length != 24) return false;
    return RegExp(r'^[0-9a-fA-F]+$').hasMatch(id);
  }

  void getDocumentsOfParent() {
    List<Document> data = documents
            .firstWhereOrNull((e) => e.parentId == previousFolders.last.id)
            ?.documents ??
        [];
    folders.value = data
        .where((e) => e.docType.toDocumentType() == DocumentType.folder)
        .toList();

    files.value = data
        .where((e) => e.docType.toDocumentType() == DocumentType.file)
        .toList();
  }

  void getDocuments({String? parentId}) async {
    if (isFetchingDocuments.value) return;

    if (!isValidObjectId(accountId.value)) {
      return Get.context?.showError('Check your URL');
    }

    isFetchingDocuments.value = true;

    final DataResponse<List<Document>> response =
        await _documentsUsecase.getDocuments(
            accountId: accountId.value,
            parentId: parentId ?? previousFolders.last.id);

    if (response.status.isNotSuccess) {
      isPermissionDenied.value = response.status.isPermissionDenied;

      if (isPermissionDenied.value) return;

      isFetchingDocuments.value = false;

      return Get.context
          ?.showError(TrConstants.getDocuments.tr, message: response.message);
    }

    addToDocuments(previousFolders.last.id, response.data ?? []);
    getDocumentsOfParent();
  }

  void addToDocuments(String id, List<Document> data) {
    if (documents.any((e) => e.parentId == id)) {
      documents.removeWhere((e) => e.parentId == id);
      documents.add(DocumentsOfParent(parentId: id, documents: data));
      isFetchingDocuments.value = false;
      return;
    }

    documents.add(DocumentsOfParent(parentId: id, documents: data));
    isFetchingDocuments.value = false;
  }

  void onBack() {
    previousFolders.removeLast();

    if (previousFolders.isEmpty) {
      Get.back(id: _dashboardController.id);
      return;
    }

    getDocuments(parentId: previousFolders.last.id);
  }

  void onTapDocument(Document document) {
    if (document.docType.toDocumentType() == DocumentType.file) {
      _viewDocumentController.selectDocumentToView(document);
      if (Get.context?.isMobile ?? false) {
        Get.toNamed(
          '${AppRoutes.accounts}/${accountId.value}/documents/${document.id}/file',
          id: _dashboardController.id,
        );
        return;
      }

      openEndDrawer();
      return;
    }

    previousFolders.add(document);
    getDocuments(parentId: document.id);
  }

  void onCreateFile({bool isUpdate = false, required Function() onRefresh}) {
    if (isUpdate) {
      Get.dialog(CreateFileDialog(
        isUpdate: isUpdate,
        accountId: accountId.value,
        parentId: previousFolders.last.id,
        onRefresh: onRefresh,
      ));
      return;
    }

    Get.dialog(CreateDocumentDialog(
      accountId: accountId.value,
      parentId: previousFolders.last.id,
      onRefresh: onRefresh,
    ));
  }

  void onCreateFolder({required Function() onRefresh}) {
    Get.dialog(CreateFolderDialog(
      accountId: accountId.value,
      parentId: previousFolders.last.id,
      onRefresh: onRefresh,
    ));
  }

  void onLongPressDocument(Document document, {required Function() onRefresh}) {
    _createDocumentController.selectDocumentToEdit(
      document,
      accountId: accountId.value,
      parentId: previousFolders.last.id,
      onRefresh: onRefresh,
    );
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
