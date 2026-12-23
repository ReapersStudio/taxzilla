import 'package:taxzilla_app/modules/document/data/model/request/create_file.dart';
import 'package:taxzilla_app/modules/document/data/model/request/create_file_request.dart';
import 'package:taxzilla_app/modules/document/data/model/request/create_folder_request.dart';
import 'package:taxzilla_app/modules/document/data/model/request/reject_document_request.dart';
import 'package:taxzilla_app/modules/document/data/model/request/update_document_request.dart';
import 'package:taxzilla_app/modules/document/domain/entities/document.dart';
import 'package:taxzilla_app/modules/document/domain/repositories/documents_repository.dart';
import 'package:taxzilla_app/modules/document/domain/usecases/documents_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class DocumentsUsecaseImpl implements DocumentsUsecase {
  final DocumentsRepository _documentsRepository;

  DocumentsUsecaseImpl(this._documentsRepository);

  @override
  Future<DataResponse> createFile({
    String? accountId,
    String? parentId,
    required List<CreateFile> files,
  }) async {
    CreateFileRequest request = CreateFileRequest(
      account: accountId,
      parent: parentId,
      files: files,
    );

    return await _documentsRepository.createFile(request: request);
  }

  @override
  Future<DataResponse<Document>> createFolder({
    required String name,
    String? accountId,
    String? parentId,
  }) async {
    CreateFolderRequest request =
        CreateFolderRequest(name: name, account: accountId, parent: parentId);

    return await _documentsRepository.createFolder(request: request);
  }

  @override
  Future<DataResponse<Document>> getDocumentById(String id) async {
    return await _documentsRepository.getDocumentById(id);
  }

  @override
  Future<DataResponse<List<Document>>> getDocuments({
    String? accountId,
    String? parentId,
    String? id,
    String? name,
  }) async {
    return await _documentsRepository.getDocuments(
      accountId: accountId,
      parentId: parentId,
      id: id,
      name: name,
    );
  }

  @override
  Future<DataResponse<String>> getDownloadLink({
    required String documentId,
  }) async {
    return await _documentsRepository.getDownloadLink(documentId: documentId);
  }

  @override
  Future<DataResponse<Document>> updateDocument({
    required String documentId,
    required String? name,
    required String? description,
  }) async {
    UpdateDocumentRequest request = UpdateDocumentRequest(
      description: description,
      name: name,
    );

    return await _documentsRepository.updateDocument(
        documentId: documentId, request: request);
  }

  @override
  Future<DataResponse<Document>> approveDocument(
      {required String documentId}) async {
    return await _documentsRepository.approveDocument(documentId: documentId);
  }

  @override
  Future<DataResponse<Document>> rejectDocument({
    required String documentId,
    required String reason,
  }) async {
    RejectDocumentRequest request = RejectDocumentRequest(reason: reason);

    return await _documentsRepository.rejectDocument(
        documentId: documentId, request: request);
  }
}
