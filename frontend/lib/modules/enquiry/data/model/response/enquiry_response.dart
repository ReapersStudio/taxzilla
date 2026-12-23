import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/enquiry/domain/entities/enquiry.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'enquiry_response.g.dart';

@JsonSerializable()
class EnquiryResponse extends DataResponse<Enquiry> {
  EnquiryResponse({
    super.message,
    super.data,
  });

  factory EnquiryResponse.fromJson(Map<String, dynamic> json) =>
      _$EnquiryResponseFromJson(json);
}
