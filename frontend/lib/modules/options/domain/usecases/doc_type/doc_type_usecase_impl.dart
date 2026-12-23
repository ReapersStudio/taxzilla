import 'package:taxzilla_app/modules/options/data/model/request/upsert_doc_type_request.dart';
import 'package:taxzilla_app/modules/options/domain/entities/doc_type.dart';
import 'package:taxzilla_app/modules/options/domain/repositories/doc_type_repository.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/doc_type/doc_type_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class DocTypeUsecaseImpl implements DocTypeUsecase {
  final DocTypeRepository _docTypeRepository;

  DocTypeUsecaseImpl(this._docTypeRepository);

  @override
  Future<DataResponse<DocType>> createDocType({required String name}) async {
    UpsertDocTypeRequest request = UpsertDocTypeRequest(name: name);
    return await _docTypeRepository.createDocType(request);
  }

  @override
  Future<DataResponse<DocType>> deactivateDocType(String id) async {
    return await _docTypeRepository.deactivateDocType(id);
  }

  @override
  Future<DataResponse<DocType>> activateDocType(String id) async {
    return await _docTypeRepository.activateDocType(id);
  }

  @override
  Future<DataResponse<DocType>> getDocTypeDetailsById(String id) async {
    return await _docTypeRepository.getDocTypeDetailsById(id);
  }

  @override
  Future<DataResponse<List<DocType>>> getDocTypes({
    bool? isActive,
    String? sortOrder,
    String? sortBy,
    String? name,
  }) async {
    return await _docTypeRepository.getDocTypes(
      isActive: isActive,
      sortBy: sortBy,
      sortOrder: sortOrder,
      name: name,
    );
  }

  @override
  Future<DataResponse<DocType>> updateDocType(
      {required String id, required String name}) async {
    UpsertDocTypeRequest request = UpsertDocTypeRequest(name: name);

    return await _docTypeRepository.updateDocType(id: id, request: request);
  }
}
