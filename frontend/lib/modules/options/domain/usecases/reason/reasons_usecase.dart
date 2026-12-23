import 'package:taxzilla_app/modules/options/domain/entities/reason.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class ReasonsUsecase {
  Future<DataResponse<List<Reason>>> getReasons({
    String? type,
  });

  Future<DataResponse<Reason>> getReasonById(String id);

  Future<DataResponse<Reason>> deactivateReason(String id);

  Future<DataResponse<Reason>> createReason({
    required String reason,
    required String type,
  });

  Future<DataResponse<Reason>> updateReason({
    required String id,
    required String reason,
    String? type,
  });
}
