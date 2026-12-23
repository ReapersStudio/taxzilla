import 'package:taxzilla_app/modules/document/data/model/request/create_file.dart';
import 'package:taxzilla_app/modules/document/domain/entities/document.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class DocumentsUsecase {
  Future<DataResponse<Document>> createFolder({
    required String name,
    String? accountId,
    String? parentId,
  });

  Future<DataResponse> createFile({
    String? accountId,
    String? parentId,
    required List<CreateFile> files,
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
    required String? name,
    required String? description,
  });

  Future<DataResponse<Document>> approveDocument({
    required String documentId,
  });

  Future<DataResponse<Document>> rejectDocument({
    required String documentId,
    required String reason,
  });
}
