import 'package:taxzilla_app/modules/enquiry/data/model/multi_service.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/request/add_note_request.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/request/assign_employee_request.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/request/change_status_request.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/request/create_enquiry_request.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/request/update_follow_up_request.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/request/update_enquiry_request.dart';
import 'package:taxzilla_app/modules/enquiry/domain/entities/enquiries.dart';
import 'package:taxzilla_app/modules/enquiry/domain/entities/enquiry.dart';
import 'package:taxzilla_app/modules/enquiry/domain/entities/work_period.dart';
import 'package:taxzilla_app/modules/enquiry/domain/repositories/enquiries_repository.dart';
import 'package:taxzilla_app/modules/enquiry/domain/usecases/enquiries_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class EnquiriesUseCaseImpl implements EnquiriesUsecase {
  final EnquiriesRepository _enquiriesRepository;

  EnquiriesUseCaseImpl(this._enquiriesRepository);

  @override
  Future<DataResponse<Enquiries>> getEnquiries({
    String? sortBy,
    String? sortOrder,
    bool? isActive,
    String? status,
    String? managedBy,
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
    return await _enquiriesRepository.getEnquiries(
      accounts: accounts,
      agents: agents,
      managedBy: managedBy,
      assignedToIds: assignedToIds,
      createdByIds: createdByIds,
      isActive: isActive,
      services: services,
      verticals: verticals,
      sortBy: sortBy,
      sortOrder: sortOrder,
      status: status,
      limit: limit,
      page: page,
      enquiryId: enquiryId,
      enquiredOnStartDate: enquiredOnStartDate,
      enquiredOnEndDate: enquiredOnEndDate,
      followupStartDate: followupStartDate,
      followupEndDate: followupEndDate,
    );
  }

  @override
  Future<DataResponse> createEnquiry({
    required String account,
    String? agent,
    String? service,
    DateTime? followup,
    DateTime? enquiredOn,
    required String assignedTo,
    String? serviceFor,
    String? serviceRemark,
    List<MultiService>? services,
  }) async {
    CreateEnquiryRequest request = CreateEnquiryRequest(
      account: account,
      service: service,
      assignedTo: assignedTo,
      followup: followup,
      serviceFor: serviceFor,
      enquiredOn: enquiredOn,
      services: services,
      agent: agent,
      serviceRemark: serviceRemark,
    );

    return await _enquiriesRepository.createEnquiry(request);
  }

  @override
  Future<DataResponse> deactivateEnquiry(String id) async {
    return await _enquiriesRepository.deactivateEnquiry(id);
  }

  @override
  Future<DataResponse> activateEnquiry(String id) async {
    return await _enquiriesRepository.activateEnquiry(id);
  }

  @override
  Future<DataResponse<Enquiry>> getEnquiryDetailsById(String id) async {
    return await _enquiriesRepository.getEnquiryDetailsById(id);
  }

  @override
  Future<DataResponse> updateEnquiry({
    required String id,
    required String account,
    required String service,
    String? serviceFor,
    DateTime? startAt,
    DateTime? endAt,
    DateTime? enquiredOn,
    List<MultiService>? services,
  }) async {
    UpdateEnquiryRequest request = UpdateEnquiryRequest(
      account: account,
      service: service,
      serviceFor: serviceFor,
      enquiredOn: enquiredOn,
      workPeriod: startAt == null || endAt == null
          ? null
          : WorkPeriod(startAt: startAt, endAt: endAt),
    );

    return await _enquiriesRepository.updateEnquiry(id: id, request: request);
  }

  @override
  Future<DataResponse> addNote(
      {required String id, required String note}) async {
    AddNoteRequest request = AddNoteRequest(note: note);

    return await _enquiriesRepository.addNote(id: id, request: request);
  }

  @override
  Future<DataResponse> assignEmployee(String id, String assignTo) async {
    AssignEmployeeRequest request = AssignEmployeeRequest(assignTo: assignTo);

    return await _enquiriesRepository.assignEmployee(id: id, request: request);
  }

  @override
  Future<DataResponse> changeStatus({
    required String id,
    required String status,
    String? reason,
    DateTime? startAt,
    DateTime? endAt,
  }) async {
    ChangeStatusRequest request = ChangeStatusRequest(
      status: status,
      reason: reason,
      workPeriod: startAt == null || endAt == null
          ? null
          : WorkPeriod(startAt: startAt, endAt: endAt),
    );

    return await _enquiriesRepository.changeStatus(id: id, request: request);
  }

  @override
  Future<DataResponse> updateFollowUpDate({
    required String id,
    required DateTime followup,
    required String reason,
  }) async {
    UpdateFollowUpRequest request =
        UpdateFollowUpRequest(followup: followup, reason: reason);

    return await _enquiriesRepository.updateFollowUpDate(
        id: id, request: request);
  }
}
