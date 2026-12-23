import 'package:file_picker/file_picker.dart';
import 'package:get/get.dart';
import 'package:internet_file/internet_file.dart';
import 'package:pdfx/pdfx.dart';
import 'package:taxzilla_app/modules/document/domain/entities/document.dart';
import 'package:taxzilla_app/modules/document/domain/resources/file_type.dart';
import 'package:taxzilla_app/modules/document/domain/usecases/documents_usecase.dart';
import 'package:taxzilla_app/shared/domain/utils/download_file/download.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class ViewDocumentController extends GetxController {
  final DocumentsUsecase _documentsUsecase;

  Rx<Document>? document;
  RxBool isFetchingDocument = false.obs;

  RxString link = ''.obs;
  RxBool isFetchingLink = false.obs;

  RxBool isDocumentLoading = true.obs;
  RxInt currentPage = 0.obs;
  RxInt totalPage = 0.obs;

  Rx<PdfController>? pdfController;

  RxBool isDownloading = false.obs;

  bool get isImageFile =>
      document?.value.fileType?.toCustomFileType()?.fileType == FileType.image;
  bool get isPdfFile =>
      document?.value.fileType?.toCustomFileType() == CustomFileType.pdf;

  ViewDocumentController(this._documentsUsecase);

  void selectDocumentToView(Document data) {
    clear();

    if (document == null) {
      document = data.obs;
      getLink(data.id,
          isPdf: data.fileType.toCustomFileType() == CustomFileType.pdf);
      return;
    }

    document!.value = data;
    getLink(data.id,
        isPdf: data.fileType.toCustomFileType() == CustomFileType.pdf);
  }

  void getLink(String id, {bool isPdf = false}) async {
    if (isFetchingLink.value) return;

    isFetchingLink.value = true;

    final response = await _documentsUsecase.getDownloadLink(documentId: id);

    if (response.status.isNotSuccess) {
      isFetchingLink.value = false;
      return Get.context?.showError(response.message);
    }

    isFetchingLink.value = false;
    link.value = response.data ?? '';

    if (!isPdf) isDocumentLoading.value = false;
    if (isPdf) setPdfController();
  }

  void setPdfController() {
    if (pdfController == null) {
      pdfController = PdfController(document: documentData()).obs;
      return;
    }

    pdfController!.value = PdfController(document: documentData());
  }

  Future<PdfDocument> documentData() {
    return PdfDocument.openData(
      InternetFile.get(
        link.value,
        progress: (receivedLength, contentLength) {
          final percentage = (receivedLength / contentLength) * 100;
          if (percentage == 100) {
            isDocumentLoading.value = false;
          }
        },
      ),
    );
  }

  void onPageChanged(int page) {
    currentPage.value = page;
  }

  void onDocumentLoaded(PdfDocument data) {
    currentPage.value = 1;
    totalPage.value = data.pagesCount;
  }

  void downloadDocument() async {
    if (document == null) {
      return Get.context?.showError('Document not found');
    }

    if (isDownloading.value) return;

    isDownloading.value = true;

    final response =
        await _documentsUsecase.getDownloadLink(documentId: document!.value.id);

    if (response.status.isNotSuccess) {
      isDownloading.value = false;
      Get.context?.showError('Get download link', message: response.message);
    }

    String? documentUrl = response.data;
    if (documentUrl == null) {
      isDownloading.value = false;
      return Get.context?.showError('Document link not found');
    }

    try {
      DownloadFile().download(documentUrl, documentToName(document!.value));
    } on Exception catch (_) {
      isDownloading.value = false;
      return Get.context?.showError('Document link not found');
    }

    isDownloading.value = false;
  }

  void clear() {
    document = null;
    pdfController = null;

    link.value = '';

    currentPage.value = 0;
    totalPage.value = 0;

    isFetchingLink.value = false;
    isDocumentLoading.value = true;
  }

  String documentToName(Document document) {
    String fileName = document.name ?? 'document';

    String name = fileName.contains('.')
        ? fileName.substring(0, fileName.indexOf('.'))
        : fileName;

    final fileType = document.fileType.toCustomFileType();

    return '$name${fileType?.extension}';
  }

  Future<void> getDocumentById(String id) async {
    if (isFetchingDocument.value) return;

    isFetchingDocument.value = true;

    final response = await _documentsUsecase.getDocumentById(id);

    isFetchingDocument.value = false;
    if (response.data == null) return;
    selectDocumentToView(response.data!);
  }
}
