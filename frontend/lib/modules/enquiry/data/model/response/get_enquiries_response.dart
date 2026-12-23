import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/enquiry/domain/entities/enquiries.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'get_enquiries_response.g.dart';

@JsonSerializable()
class GetEnquiriesResponse extends DataResponse<Enquiries> {
  GetEnquiriesResponse({
    super.message,
    super.data,
  });

  factory GetEnquiriesResponse.fromJson(Map<String, dynamic> json) =>
      _$GetEnquiriesResponseFromJson(json);
}
