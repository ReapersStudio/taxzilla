import 'package:dio/dio.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:taxzilla_app/modules/enquiry/data/data_source/enquiries_api_service.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/request/add_note_request.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/request/assign_employee_request.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/request/change_status_request.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/request/create_enquiry_request.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/request/update_follow_up_request.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/request/update_enquiry_request.dart';
import 'package:taxzilla_app/modules/enquiry/domain/entities/enquiries.dart';
import 'package:taxzilla_app/modules/enquiry/domain/entities/enquiry.dart';
import 'package:taxzilla_app/modules/enquiry/domain/repositories/enquiries_repository.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class EnquiriesRepositoryImpl implements EnquiriesRepository {
  final EnquiriesApiService _enquiriesApiService;
  EnquiriesRepositoryImpl(this._enquiriesApiService);

  @override
  Future<DataResponse<Enquiries>> getEnquiries({
    String? sortBy,
    String? sortOrder,
    bool? isActive,
    String? managedBy,
    String? status,
    int? limit,
    int? page,
    String? enquiryId,
    DateTime? enquiredOnStartDate,
    DateTime? enquiredOnEndDate,
    DateTime? followupStartDate,
    DateTime? followupEndDate,
    List<String>? accounts,
    List<String>? agents,
    List<String>? assignedToIds,
    List<String>? createdByIds,
    List<String>? services,
    List<String>? verticals,
  }) async {
    try {
      final response = await _enquiriesApiService.getEnquiries(
        sortBy: sortBy,
        sortOrder: sortOrder,
        isActive: isActive,
        managedBy: managedBy,
        status: status,
        enquiryId: enquiryId,
        enquiredOnStartDate: enquiredOnStartDate?.toIso8601String(),
        enquiredOnEndDate: enquiredOnEndDate?.toIso8601String(),
        followupStartDate: followupStartDate?.toIso8601String(),
        followupEndDate: followupEndDate?.toIso8601String(),
        account: accounts.isNullOrEmpty() ? null : accounts!.join(','),
        agent: agents.isNullOrEmpty() ? null : agents!.join(','),
        assignedTo:
            assignedToIds.isNullOrEmpty() ? null : assignedToIds!.join(','),
        createdBy:
            createdByIds.isNullOrEmpty() ? null : createdByIds!.join(','),
        service: services.isNullOrEmpty() ? null : services!.join(','),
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
  Future<DataResponse> createEnquiry(CreateEnquiryRequest request) async {
    try {
      final response = await _enquiriesApiService.createEnquiry(request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse> activateEnquiry(String id) async {
    try {
      final response = await _enquiriesApiService.activateEnquiry(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse> deactivateEnquiry(String id) async {
    try {
      final response = await _enquiriesApiService.deactivateEnquiry(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse> assignEmployee(
      {required String id, required AssignEmployeeRequest request}) async {
    try {
      final response = await _enquiriesApiService.assignEmployee(id, request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse> changeStatus(
      {required String id, required ChangeStatusRequest request}) async {
    try {
      final response = await _enquiriesApiService.changeStatus(id, request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse> updateFollowUpDate(
      {required String id, required UpdateFollowUpRequest request}) async {
    try {
      final response =
          await _enquiriesApiService.updateFollowUpDate(id, request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse> addNote(
      {required String id, required AddNoteRequest request}) async {
    try {
      final response = await _enquiriesApiService.addNote(id, request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Enquiry>> getEnquiryDetailsById(String id) async {
    try {
      final response = await _enquiriesApiService.getEnquiryById(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse> updateEnquiry(
      {required String id, required UpdateEnquiryRequest request}) async {
    try {
      final response = await _enquiriesApiService.updateEnquiry(id, request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }
}
