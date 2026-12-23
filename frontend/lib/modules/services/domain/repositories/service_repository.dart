import 'package:taxzilla_app/modules/services/data/model/request/service/compliant_service_request.dart';
import 'package:taxzilla_app/modules/services/data/model/request/service/next_recurrence_request.dart';
import 'package:taxzilla_app/modules/services/data/model/request/service/reject_service_request.dart';
import 'package:taxzilla_app/modules/services/data/model/request/service/update_service_pricing_request.dart';
import 'package:taxzilla_app/modules/services/data/model/request/service/upsert_service_request.dart';
import 'package:taxzilla_app/modules/services/domain/entities/recurrence_info.dart';
import 'package:taxzilla_app/modules/services/domain/entities/service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/paginated_response.dart';

abstract class ServiceRepository {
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

  Future<DataResponse<Service>> rejectService(
      String id, RejectServiceRequest request);

  Future<DataResponse<Service>> createService(UpsertServiceRequest request);

  Future<DataResponse<Service>> updateService(
      {required String id, required UpsertServiceRequest request});

  Future<DataResponse<Service>> updateServicePricing(
      {required String id, required UpdateServicePricingRequest request});

  Future<DataResponse<Service>> addCompliantService(
      {required String id, required CompliantServiceRequest request});

  Future<DataResponse<Service>> removeCompliantService(
      {required String id, required CompliantServiceRequest request});

  Future<DataResponse<RecurrenceInfo>> calculateRecurrence(
      {required String id, required NextRecurrenceRequest request});
}
