import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/modules/document/data/data_source/create_document_service.dart';
import 'package:taxzilla_app/modules/document/data/data_source/document_api_service.dart';
import 'package:taxzilla_app/modules/document/data/model/request/create_file_request.dart';
import 'package:taxzilla_app/modules/document/data/model/request/create_folder_request.dart';
import 'package:taxzilla_app/modules/document/data/model/request/reject_document_request.dart';
import 'package:taxzilla_app/modules/document/data/model/request/update_document_request.dart';
import 'package:taxzilla_app/modules/document/data/model/response/document_response.dart';
import 'package:taxzilla_app/modules/document/data/model/response/get_document_download_link.dart';
import 'package:taxzilla_app/modules/document/data/model/response/get_documents_response.dart';
import 'package:taxzilla_app/modules/document/domain/entities/document.dart';
import 'package:taxzilla_app/modules/document/domain/repositories/documents_repository.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/response/message_response.dart';

class DocumentsRepositoryImpl implements DocumentsRepository {
  final DocumentApiService _documentApiService;
  final CreateDocumentService _createDocumentService;

  DocumentsRepositoryImpl(
      this._documentApiService, this._createDocumentService);

  @override
  Future<DataResponse> createFile({required CreateFileRequest request}) async {
    try {
      final DataResponse<MessageResponse> response =
          await _createDocumentService.createFile(request);

      return DataResponse(
        message: response.data?.message,
        status: response.status,
      );
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Document>> createFolder(
      {required CreateFolderRequest request}) async {
    try {
      final HttpResponse<DocumentResponse> response =
          await _documentApiService.createFolder(request);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Document>> getDocumentById(String id) async {
    try {
      final HttpResponse<DocumentResponse> response =
          await _documentApiService.getDocumentById(id);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<List<Document>>> getDocuments({
    String? accountId,
    String? parentId,
    String? id,
    String? name,
  }) async {
    try {
      final HttpResponse<GetDocumentsResponse> response =
          await _documentApiService.getDocuments(
        accountId,
        parentId: parentId,
        id: id,
        name: name,
      );

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<String>> getDownloadLink(
      {required String documentId}) async {
    try {
      final HttpResponse<GetDocumentDownloadLink> response =
          await _documentApiService.downloadDocument(documentId);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Document>> updateDocument(
      {required String documentId,
      required UpdateDocumentRequest request}) async {
    try {
      final HttpResponse<DocumentResponse> response =
          await _documentApiService.updateDocument(documentId, request);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Document>> approveDocument(
      {required String documentId}) async {
    try {
      final HttpResponse<DocumentResponse> response =
          await _documentApiService.approveDocument(documentId);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Document>> rejectDocument(
      {required String documentId,
      required RejectDocumentRequest request}) async {
    try {
      final HttpResponse<DocumentResponse> response =
          await _documentApiService.rejectDocument(documentId, request);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }
}
