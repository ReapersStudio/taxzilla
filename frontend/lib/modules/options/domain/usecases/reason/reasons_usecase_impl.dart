import 'package:taxzilla_app/modules/options/data/model/request/reason/upsert_reason_request.dart';
import 'package:taxzilla_app/modules/options/domain/entities/reason.dart';
import 'package:taxzilla_app/modules/options/domain/repositories/reasons_repository.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/reason/reasons_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class ReasonsUsecaseImpl implements ReasonsUsecase {
  final ReasonsRepository _reasonsRepository;

  ReasonsUsecaseImpl(this._reasonsRepository);
  @override
  Future<DataResponse<List<Reason>>> getReasons({String? type}) async {
    return await _reasonsRepository.getReasons(type: type);
  }

  @override
  Future<DataResponse<Reason>> createReason({
    required String reason,
    required String type,
  }) async {
    UpsertReasonRequest request =
        UpsertReasonRequest(reason: reason, type: type);

    return await _reasonsRepository.createReason(request: request);
  }

  @override
  Future<DataResponse<Reason>> deactivateReason(String id) async {
    return await _reasonsRepository.deactivateReason(id);
  }

  @override
  Future<DataResponse<Reason>> getReasonById(String id) async {
    return await _reasonsRepository.getReasonById(id);
  }

  @override
  Future<DataResponse<Reason>> updateReason(
      {required String id, required String reason, String? type}) async {
    UpsertReasonRequest request =
        UpsertReasonRequest(reason: reason, type: type);

    return await _reasonsRepository.updateReason(id: id, request: request);
  }
}
