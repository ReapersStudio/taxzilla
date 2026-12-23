import 'package:taxzilla_app/modules/document/data/model/request/create_file_request.dart';
import 'package:taxzilla_app/modules/document/data/model/request/create_folder_request.dart';
import 'package:taxzilla_app/modules/document/data/model/request/reject_document_request.dart';
import 'package:taxzilla_app/modules/document/data/model/request/update_document_request.dart';
import 'package:taxzilla_app/modules/document/domain/entities/document.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class DocumentsRepository {
  Future<DataResponse<Document>> createFolder({
    required CreateFolderRequest request,
  });

  Future<DataResponse> createFile({
    required CreateFileRequest request,
  });

  Future<DataResponse<Document>> getDocumentById(String id);

  Future<DataResponse<List<Document>>> getDocuments({
    String? accountId,
    String? parentId,
    String? id,
    String? name,
  });

  Future<DataResponse<String>> getDownloadLink({required String documentId});

  Future<DataResponse<Document>> updateDocument({
    required String documentId,
    required UpdateDocumentRequest request,
  });

  Future<DataResponse<Document>> approveDocument({
    required String documentId,
  });

  Future<DataResponse<Document>> rejectDocument({
    required String documentId,
    required RejectDocumentRequest request,
  });
}
