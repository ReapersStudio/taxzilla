import 'package:taxzilla_app/modules/services/data/model/request/service/compliant_service_request.dart';
import 'package:taxzilla_app/modules/services/data/model/request/service/process_request.dart';
import 'package:taxzilla_app/modules/services/data/model/request/service/reject_service_request.dart';
import 'package:taxzilla_app/modules/services/data/model/request/service/update_service_pricing_request.dart';
import 'package:taxzilla_app/modules/services/data/model/request/service/upsert_service_request.dart';
import 'package:taxzilla_app/modules/services/domain/entities/price.dart';
import 'package:taxzilla_app/modules/services/domain/entities/recur_at.dart';
import 'package:taxzilla_app/modules/services/domain/entities/recur_period.dart';
import 'package:taxzilla_app/modules/services/domain/entities/service.dart';
import 'package:taxzilla_app/modules/services/domain/repositories/service_repository.dart';
import 'package:taxzilla_app/modules/services/domain/usecases/service/service_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/paginated_response.dart';

class ServiceUseCaseImpl implements ServiceUsecase {
  final ServiceRepository _serviceRepository;

  ServiceUseCaseImpl(this._serviceRepository);

  @override
  Future<DataResponse<PaginatedResponse<Service>>> getServices({
    bool? isActive,
    bool? isApproved,
    String? sortOrder,
    String? sortBy,
    List<String>? verticals,
    String? name,
    int? limit,
    int? page,
  }) async {
    return await _serviceRepository.getServices(
      isActive: isActive,
      isApproved: isApproved,
      sortBy: sortBy,
      sortOrder: sortOrder,
      verticals: verticals,
      name: name,
      limit: limit,
      page: page,
    );
  }

  @override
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
  }) async {
    UpsertServiceRequest request = UpsertServiceRequest(
      name: name,
      description: description,
      vertical: vertical,
      recurAt: recurAt,
      recurPeriod: recurPeriod,
      repeatType: repeatType,
      process: process,
      sites: sites,
      compliantServices: compliantServices,
    );

    return await _serviceRepository.createService(request);
  }

  @override
  Future<DataResponse<Service>> deactivateService(String id) async {
    return await _serviceRepository.deactivateService(id);
  }

  @override
  Future<DataResponse<Service>> activateService(String id) async {
    return await _serviceRepository.activateService(id);
  }

  @override
  Future<DataResponse<Service>> approveService(String id) async {
    return await _serviceRepository.approveService(id);
  }

  @override
  Future<DataResponse<Service>> rejectService(
      String id, String replaceWith) async {
    RejectServiceRequest request =
        RejectServiceRequest(replaceWith: replaceWith);
    return await _serviceRepository.rejectService(id, request);
  }

  @override
  Future<DataResponse<Service>> getServiceDetailsById(String id) async {
    return await _serviceRepository.getServiceDetailsById(id);
  }

  @override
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
  }) async {
    UpsertServiceRequest request = UpsertServiceRequest(
      name: name,
      description: description,
      vertical: verticalId,
      recurAt: recurAt,
      recurPeriod: recurPeriod,
      repeatType: repeatType,
      process: process,
      sites: sites,
      compliantServices: compliantServices,
    );

    return await _serviceRepository.updateService(id: id, request: request);
  }

  @override
  Future<DataResponse<Service>> updateServicePricing({
    required String id,
    List<Price>? fees,
    Price? serviceCharge,
    Price? totalAmount,
  }) async {
    UpdateServicePricingRequest request = UpdateServicePricingRequest(
        fees: fees, serviceCharge: serviceCharge, totalAmount: totalAmount);

    return await _serviceRepository.updateServicePricing(
        id: id, request: request);
  }

  @override
  Future<DataResponse<Service>> addCompliantService(
      {required String id, required String service}) async {
    CompliantServiceRequest request = CompliantServiceRequest(service: service);

    return await _serviceRepository.addCompliantService(
        id: id, request: request);
  }

  @override
  Future<DataResponse<Service>> removeCompliantService(
      {required String id, required String service}) async {
    CompliantServiceRequest request = CompliantServiceRequest(service: service);

    return await _serviceRepository.removeCompliantService(
        id: id, request: request);
  }
}
