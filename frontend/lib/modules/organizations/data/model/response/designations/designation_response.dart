import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/designation.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'designation_response.g.dart';

@JsonSerializable()
class DesignationResponse extends DataResponse<Designation> {
  DesignationResponse({
    super.message,
    super.data,
  });

  factory DesignationResponse.fromJson(Map<String, dynamic> json) =>
      _$DesignationResponseFromJson(json);

}
