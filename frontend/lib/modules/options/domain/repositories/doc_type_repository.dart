import 'package:taxzilla_app/modules/options/data/model/request/upsert_doc_type_request.dart';
import 'package:taxzilla_app/modules/options/domain/entities/doc_type.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class DocTypeRepository {
  Future<DataResponse<List<DocType>>> getDocTypes({
    bool? isActive,
    String? sortOrder,
    String? sortBy,
    String? name,
  });

  Future<DataResponse<DocType>> getDocTypeDetailsById(String id);

  Future<DataResponse<DocType>> deactivateDocType(String id);

  Future<DataResponse<DocType>> activateDocType(String id);

  Future<DataResponse<DocType>> createDocType(UpsertDocTypeRequest request);

  Future<DataResponse<DocType>> updateDocType(
      {required String id, required UpsertDocTypeRequest request});
}
