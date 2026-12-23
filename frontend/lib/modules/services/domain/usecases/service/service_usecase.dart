import 'package:taxzilla_app/modules/services/data/model/request/service/process_request.dart';
import 'package:taxzilla_app/modules/services/domain/entities/price.dart';
import 'package:taxzilla_app/modules/services/domain/entities/recur_at.dart';
import 'package:taxzilla_app/modules/services/domain/entities/recur_period.dart';
import 'package:taxzilla_app/modules/services/domain/entities/service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/paginated_response.dart';

abstract class ServiceUsecase {
  Future<DataResponse<PaginatedResponse<Service>>> getServices({
    bool? isActive,
    bool? isApproved,
    String? sortOrder,
    String? sortBy,
    List<String>? verticals,
    String? name,
    int? limit,
    int? page,
  });

  Future<DataResponse<Service>> getServiceDetailsById(String id);

  Future<DataResponse<Service>> deactivateService(String id);

  Future<DataResponse<Service>> activateService(String id);

  Future<DataResponse<Service>> approveService(String id);

  Future<DataResponse<Service>> rejectService(String id, String replaceWith);

  Future<DataResponse<Service>> addCompliantService(
      {required String id, required String service});

  Future<DataResponse<Service>> removeCompliantService(
      {required String id, required String service});

  Future<DataResponse<Service>> createService({
    required String name,
    required String vertical,
    String? description,
    String? repeatType,
    RecurAt? recurAt,
    RecurPeriod? recurPeriod,
    ProcessRequest? process,
    List<String>? sites,
    List<String>? compliantServices,
  });

  Future<DataResponse<Service>> updateService({
    required String id,
    required String name,
    required String verticalId,
    String? description,
    String? repeatType,
    RecurAt? recurAt,
    RecurPeriod? recurPeriod,
    ProcessRequest? process,
    List<String>? sites,
    List<String>? compliantServices,
  });

  Future<DataResponse<Service>> updateServicePricing({
    required String id,
    List<Price>? fees,
    Price? serviceCharge,
    Price? totalAmount,
  });
}
