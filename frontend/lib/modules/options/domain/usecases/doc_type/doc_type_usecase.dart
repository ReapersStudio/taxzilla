import 'package:taxzilla_app/modules/options/domain/entities/doc_type.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class DocTypeUsecase {
  Future<DataResponse<List<DocType>>> getDocTypes({
    bool? isActive,
    String? sortOrder,
    String? sortBy,
    String? name,
  });

  Future<DataResponse<DocType>> getDocTypeDetailsById(String id);

  Future<DataResponse<DocType>> deactivateDocType(String id);

  Future<DataResponse<DocType>> activateDocType(String id);

  Future<DataResponse<DocType>> createDocType({
    required String name,
  });

  Future<DataResponse<DocType>> updateDocType({
    required String id,
    required String name,
  });
}
