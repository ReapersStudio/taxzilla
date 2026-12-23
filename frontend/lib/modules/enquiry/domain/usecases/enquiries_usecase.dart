import 'package:taxzilla_app/modules/enquiry/data/model/multi_service.dart';
import 'package:taxzilla_app/modules/enquiry/domain/entities/enquiries.dart';
import 'package:taxzilla_app/modules/enquiry/domain/entities/enquiry.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class EnquiriesUsecase {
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
  });

  Future<DataResponse<Enquiry>> getEnquiryDetailsById(String id);

  Future<DataResponse> deactivateEnquiry(String id);

  Future<DataResponse> activateEnquiry(String id);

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
  });

  Future<DataResponse> updateEnquiry({
    required String id,
    required String account,
    required String service,
    String? serviceFor,
    DateTime? startAt,
    DateTime? endAt,
    DateTime? enquiredOn,
    List<MultiService>? services,
  });

  Future<DataResponse> assignEmployee(String id, String assignTo);

  Future<DataResponse> changeStatus({
    required String id,
    required String status,
    String? reason,
    DateTime? startAt,
    DateTime? endAt,
  });

  Future<DataResponse> updateFollowUpDate({
    required String id,
    required DateTime followup,
    required String reason,
  });

  Future<DataResponse> addNote({required String id, required String note});
}
