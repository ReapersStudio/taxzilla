import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'update_employee_profile_picture_response.g.dart';

@JsonSerializable()
class UpdateEmployeeProfilePictureResponse extends DataResponse {
  UpdateEmployeeProfilePictureResponse({
    super.message,
    super.status,
    super.data,
  });

  factory UpdateEmployeeProfilePictureResponse.fromJson(
          Map<String, dynamic> json) =>
      _$UpdateEmployeeProfilePictureResponseFromJson(json);
}
