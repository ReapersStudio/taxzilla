import 'package:taxzilla_app/modules/services/data/model/request/required_docs/delete_required_doc_request.dart';
import 'package:taxzilla_app/modules/services/data/model/request/required_docs/upsert_required_doc_request.dart';
import 'package:taxzilla_app/modules/services/domain/entities/required_docs/required_docs_data.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class RequiredDocsRepository {
  Future<DataResponse<RequiredDocsData>> getRequiredDocs(String serviceId);

  Future<DataResponse<RequiredDocsData>> addRequiredDoc(String serviceId,
      {required UpsertRequiredDocRequest request});

  Future<DataResponse<RequiredDocsData>> updateRequiredDoc(String serviceId,
      {required UpsertRequiredDocRequest request});

  Future<DataResponse<RequiredDocsData>> deleteRequiredDoc(String serviceId,
      {required DeleteRequiredDocRequest request});
}
