import 'package:taxzilla_app/modules/services/domain/entities/required_docs/required_docs_data.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class RequiredDocsUsecase {
  Future<DataResponse<RequiredDocsData>> getRequiredDocs(String serviceId);

  Future<DataResponse<RequiredDocsData>> updateRequiredDoc(
    String serviceId, {
    required String docType,
    String? note,
    bool? isMandatory,
  });

  Future<DataResponse<RequiredDocsData>> addRequiredDoc(
    String serviceId, {
    required String docType,
    String? note,
    bool? isMandatory,
  });

  Future<DataResponse<RequiredDocsData>> deleteRequiredDoc(
    String serviceId,
    String docType,
  );
}
