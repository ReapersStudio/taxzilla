import 'package:dio/dio.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:taxzilla_app/modules/services/data/data_source/services_api_service.dart';
import 'package:taxzilla_app/modules/services/data/model/request/service/compliant_service_request.dart';
import 'package:taxzilla_app/modules/services/data/model/request/service/next_recurrence_request.dart';
import 'package:taxzilla_app/modules/services/data/model/request/service/reject_service_request.dart';
import 'package:taxzilla_app/modules/services/data/model/request/service/update_service_pricing_request.dart';
import 'package:taxzilla_app/modules/services/data/model/request/service/upsert_service_request.dart';
import 'package:taxzilla_app/modules/services/domain/entities/recurrence_info.dart';
import 'package:taxzilla_app/modules/services/domain/entities/service.dart';
import 'package:taxzilla_app/modules/services/domain/repositories/service_repository.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/paginated_response.dart';

class ServiceRepositoryImpl implements ServiceRepository {
  final ServicesApiService _servicesApiService;
  ServiceRepositoryImpl(this._servicesApiService);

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
    try {
      final response = await _servicesApiService.getServices(
        isActive: isActive,
        isApproved: isApproved,
        sortBy: sortBy,
        sortOrder: sortOrder,
        name: name,
        vertical: verticals.isNullOrEmpty() ? null : verticals!.join(','),
        limit: limit,
        page: page,
      );
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Service>> createService(
      UpsertServiceRequest request) async {
    try {
      final response = await _servicesApiService.createService(request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Service>> activateService(String id) async {
    try {
      final response = await _servicesApiService.activateService(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Service>> deactivateService(String id) async {
    try {
      final response = await _servicesApiService.deactivateService(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Service>> approveService(String id) async {
    try {
      final response = await _servicesApiService.approveService(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Service>> rejectService(
      String id, RejectServiceRequest request) async {
    try {
      final response = await _servicesApiService.rejectService(id, request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Service>> getServiceDetailsById(String id) async {
    try {
      final response = await _servicesApiService.getServiceById(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Service>> updateService(
      {required String id, required UpsertServiceRequest request}) async {
    try {
      final response = await _servicesApiService.updateService(id, request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Service>> updateServicePricing(
      {required String id,
      required UpdateServicePricingRequest request}) async {
    try {
      final response =
          await _servicesApiService.updateServicePricing(id, request);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Service>> addCompliantService(
      {required String id, required CompliantServiceRequest request}) async {
    try {
      final response =
          await _servicesApiService.addCompliantService(id, request);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Service>> removeCompliantService(
      {required String id, required CompliantServiceRequest request}) async {
    try {
      final response =
          await _servicesApiService.removeCompliantService(id, request);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<RecurrenceInfo>> calculateRecurrence(
      {required String id, required NextRecurrenceRequest request}) async {
    try {
      final response =
          await _servicesApiService.calculateRecurrence(id, request);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }
}
