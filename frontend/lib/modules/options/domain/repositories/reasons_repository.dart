import 'package:taxzilla_app/modules/options/data/model/request/reason/upsert_reason_request.dart';
import 'package:taxzilla_app/modules/options/domain/entities/reason.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class ReasonsRepository {
  Future<DataResponse<List<Reason>>> getReasons({
    String? type,
  });

  Future<DataResponse<Reason>> getReasonById(String id);

  Future<DataResponse<Reason>> deactivateReason(String id);

  Future<DataResponse<Reason>> createReason(
      {required UpsertReasonRequest request});

  Future<DataResponse<Reason>> updateReason(
      {required String id, required UpsertReasonRequest request});
}
