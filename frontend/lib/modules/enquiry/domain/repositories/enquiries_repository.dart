import 'package:taxzilla_app/modules/enquiry/data/model/request/add_note_request.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/request/assign_employee_request.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/request/change_status_request.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/request/create_enquiry_request.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/request/update_follow_up_request.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/request/update_enquiry_request.dart';
import 'package:taxzilla_app/modules/enquiry/domain/entities/enquiries.dart';
import 'package:taxzilla_app/modules/enquiry/domain/entities/enquiry.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class EnquiriesRepository {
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
  });

  Future<DataResponse<Enquiry>> getEnquiryDetailsById(String id);

  Future<DataResponse> deactivateEnquiry(String id);

  Future<DataResponse> activateEnquiry(String id);

  Future<DataResponse> createEnquiry(CreateEnquiryRequest request);

  Future<DataResponse> updateEnquiry(
      {required String id, required UpdateEnquiryRequest request});

  Future<DataResponse> assignEmployee(
      {required String id, required AssignEmployeeRequest request});

  Future<DataResponse> changeStatus(
      {required String id, required ChangeStatusRequest request});

  Future<DataResponse> updateFollowUpDate(
      {required String id, required UpdateFollowUpRequest request});

  Future<DataResponse> addNote(
      {required String id, required AddNoteRequest request});
}
