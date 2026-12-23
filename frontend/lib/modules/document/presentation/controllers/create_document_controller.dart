import 'package:file_picker/file_picker.dart';
import 'package:flutter_dropzone/flutter_dropzone.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/document/data/model/request/create_file.dart';
import 'package:taxzilla_app/modules/document/domain/entities/document.dart';
import 'package:taxzilla_app/modules/document/domain/resources/document_type.dart';
import 'package:taxzilla_app/modules/document/domain/resources/file_type.dart';
import 'package:taxzilla_app/modules/document/domain/usecases/documents_usecase.dart';
import 'package:taxzilla_app/modules/document/presentation/pages/widget/dialog/create_file_dialog.dart';
import 'package:taxzilla_app/modules/document/presentation/pages/widget/dialog/create_folder_dialog.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class CreateDocumentController extends GetxController {
  final DocumentsUsecase _documentsUsecase;

  Rx<TextFieldState> folderNameState = TextFieldState().obs;
  Rx<TextFieldState> nameState = TextFieldState().obs;
  Rx<TextFieldState> descriptionState = TextFieldState().obs;
  Rx<TextFieldState> folderDescriptionState = TextFieldState().obs;
  Rx<TextFieldState> fileState = TextFieldState().obs;

  RxBool isCreatingOrUpdatingFolder = false.obs;
  RxBool isCreatingOrUpdatingFile = false.obs;

  Rx<PlatformFile>? selectedFile;

  Rx<Document>? selectedDocument;

  Rx<DropzoneViewController>? _dropzoneController;
  RxString message = 'Drag & Drop to Upload.'.obs;
  RxBool hoveredOnDropzone = false.obs;
  RxList<CreateFile> files = <CreateFile>[].obs;

  CreateDocumentController(this._documentsUsecase);

  bool get _isCreateFolderValid {
    if (folderNameState.text.isEmpty) {
      folderNameState.error(TrConstants.folderNameCannotBeEmpty.tr);
      return false;
    }
    folderNameState.clearError();

    return true;
  }

  void createFolder(
      {required String accountId,
      required Function() onRefresh,
      String? parentId}) async {
    if (isCreatingOrUpdatingFolder.value || !_isCreateFolderValid) return;

    isCreatingOrUpdatingFolder.value = true;

    final DataResponse<Document> response =
        await _documentsUsecase.createFolder(
      name: folderNameState.text,
      accountId: accountId,
      parentId: parentId,
    );

    handleResponse(response, onRefresh: onRefresh);
  }

  void updateFolder({required Function() onRefresh}) async {
    if (selectedDocument == null) return;

    if (isCreatingOrUpdatingFolder.value || !_isCreateFolderValid) return;

    isCreatingOrUpdatingFolder.value = true;

    final response = await _documentsUsecase.updateDocument(
      name: folderNameState.text,
      description: folderDescriptionState.text,
      documentId: selectedDocument!.value.id,
    );

    handleResponse(response, onRefresh: onRefresh);
  }

  bool get _isUpdateFileValid {
    if (nameState.text.isEmpty) {
      nameState.error(TrConstants.fileNameCannotBeEmpty.tr);
      return false;
    }
    nameState.clearError();

    if (descriptionState.text.isEmpty) {
      descriptionState.error(TrConstants.descriptionCannotBeEmpty.tr);
      return false;
    }
    descriptionState.clearError();

    return true;
  }

  void createFile(
      {String? accountId,
      required Function() onRefresh,
      String? parentId}) async {
    if (isCreatingOrUpdatingFile.value) return;

    if (files.isEmpty) {
      return Get.context?.showError('Select a file to Upload');
    }

    isCreatingOrUpdatingFile.value = true;

    final DataResponse response = await _documentsUsecase.createFile(
      accountId: accountId,
      parentId: parentId,
      files: files,
    );

    handleResponse(response, onRefresh: onRefresh);
  }

  void updateFile({required Function() onRefresh}) async {
    if (selectedDocument == null) return;

    if (isCreatingOrUpdatingFile.value || !_isUpdateFileValid) return;

    isCreatingOrUpdatingFile.value = true;

    final response = await _documentsUsecase.updateDocument(
      name: nameState.text,
      description: descriptionState.text,
      documentId: selectedDocument!.value.id,
    );

    handleResponse(response, onRefresh: onRefresh);
  }

  void setFile(PlatformFile? file) {
    if (file == null) return;

    if (selectedFile == null) {
      selectedFile = file.obs;
      return;
    }

    selectedFile!.value = file;
  }

  void handleFile({String? errorMessage, PlatformFile? file}) {
    if (errorMessage != null) {
      fileState.error(errorMessage);
      return;
    }

    setFile(file);
  }

  void setDropZoneController(DropzoneViewController ctrl) {
    if (_dropzoneController == null) {
      _dropzoneController = ctrl.obs;
      return;
    }

    _dropzoneController!.value = ctrl;
  }

  void onHover() {
    hoveredOnDropzone.value = true;
  }

  void onLeave() {
    hoveredOnDropzone.value = false;
  }

  /// if we drop a 10 files this function is called 10 times.
  /// This function is Called every one time of the file is added
  ///
  void onDrop(List<DropzoneFileInterface>? items) async {
    if (items.isNullOrEmpty()) return;

    for (var file in items!) {
      final String type = file.type;
      final fileData = await _dropzoneController?.value.getFileData(file);
      CustomFileType? fileType = type.toCustomFileTypeFromContentType;

      if (fileType == null) {
        return Get.context?.showError('Invalid file type');
      }

      if (fileData != null) {
        files.add(
          CreateFile(
            file: fileData,
            fileName: file.name,
            fileType: fileType,
          ),
        );
      }
    }
  }

  void onPickFiles() async {
    await FilePicker.platform
        .pickFiles(
            allowMultiple: true,
            type: FileType.custom,
            allowedExtensions: CustomFileType.values.map((e) => e.id).toList())
        .then((result) {
      if (result == null) return;

      if (result.files.isNotEmpty) {
        addFiles(result);
        return;
      }
    });
  }

  void addFiles(FilePickerResult result) {
    for (var e in result.files) {
      CustomFileType? fileType = e.extension.toCustomFileType();

      if (fileType == null) {
        return Get.context?.showError('Invalid file type');
      }

      files.add(
        CreateFile(
          fileType: fileType,
          file: e.bytes!,
          fileName: e.name,
        ),
      );
    }
  }

  void handleResponse(DataResponse response, {required Function() onRefresh}) {
    if (response.status.isNotSuccess) {
      isCreatingOrUpdatingFolder.value = false;
      isCreatingOrUpdatingFile.value = false;
      return Get.context?.showError(response.message);
    }

    onRefresh();
    closeDialog();
    return Get.context?.showSuccess(response.message);
  }

  void selectDocumentToEdit(Document document,
      {required String accountId,
      String? parentId,
      required Function() onRefresh}) {
    setDocument(document);

    if (document.docType.toDocumentType() == DocumentType.file) {
      Get.dialog(CreateFileDialog(
          isUpdate: true,
          accountId: accountId,
          parentId: parentId,
          onRefresh: onRefresh));
      return;
    }

    Get.dialog(
      CreateFolderDialog(
        isUpdate: true,
        accountId: accountId,
        parentId: parentId,
        onRefresh: onRefresh,
      ),
    );
  }

  void setDocument(Document document) {
    if (document.docType.toDocumentType() == DocumentType.file) {
      nameState.value.controller.text = document.name ?? '';
      descriptionState.value.controller.text = document.description ?? '';
    } else {
      folderNameState.value.controller.text = document.name ?? '';
      folderDescriptionState.value.controller.text = document.description ?? '';
    }

    if (selectedDocument == null) {
      selectedDocument = document.obs;
      return;
    }

    selectedDocument!.value = document;
  }

  void clear() {
    nameState.clear();
    descriptionState.clear();
    folderNameState.clear();
    folderDescriptionState.clear();
    fileState.clear();
    selectedFile = null;
    selectedDocument = null;
    isCreatingOrUpdatingFile.value = false;
    isCreatingOrUpdatingFolder.value = false;
    files.value = [];
  }

  void closeDialog() {
    Get.back();
    clear();
  }

  void clearFiles() {
    files.value = [];
  }

  void onRemoveFile(int index) {
    files.removeAt(index);
  }
}
