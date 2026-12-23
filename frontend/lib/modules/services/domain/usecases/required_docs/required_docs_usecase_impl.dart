import 'package:taxzilla_app/modules/services/data/model/request/required_docs/delete_required_doc_request.dart';
import 'package:taxzilla_app/modules/services/data/model/request/required_docs/upsert_required_doc_request.dart';
import 'package:taxzilla_app/modules/services/domain/entities/required_docs/required_docs_data.dart';
import 'package:taxzilla_app/modules/services/domain/repositories/required_docs_repository.dart';
import 'package:taxzilla_app/modules/services/domain/usecases/required_docs/required_docs_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class RequiredDocsUsecaseImpl implements RequiredDocsUsecase {
  final RequiredDocsRepository _requiredDocsRepository;

  RequiredDocsUsecaseImpl(this._requiredDocsRepository);

  @override
  Future<DataResponse<RequiredDocsData>> addRequiredDoc(
    String serviceId, {
    required String docType,
    String? note,
    bool? isMandatory,
  }) async {
    final UpsertRequiredDocRequest request = UpsertRequiredDocRequest(
      docType: docType,
      isMandatory: isMandatory,
      note: note,
    );

    return await _requiredDocsRepository.addRequiredDoc(
      serviceId,
      request: request,
    );
  }

  @override
  Future<DataResponse<RequiredDocsData>> deleteRequiredDoc(
    String serviceId,
    String docType,
  ) async {
    final DeleteRequiredDocRequest request =
        DeleteRequiredDocRequest(docType: docType);

    return await _requiredDocsRepository.deleteRequiredDoc(
      serviceId,
      request: request,
    );
  }

  @override
  Future<DataResponse<RequiredDocsData>> getRequiredDocs(
      String serviceId) async {
    return await _requiredDocsRepository.getRequiredDocs(serviceId);
  }

  @override
  Future<DataResponse<RequiredDocsData>> updateRequiredDoc(
    String serviceId, {
    required String docType,
    String? note,
    bool? isMandatory,
  }) async {
    final UpsertRequiredDocRequest request = UpsertRequiredDocRequest(
      docType: docType,
      isMandatory: isMandatory,
      note: note,
    );

    return await _requiredDocsRepository.updateRequiredDoc(
      serviceId,
      request: request,
    );
  }
}
