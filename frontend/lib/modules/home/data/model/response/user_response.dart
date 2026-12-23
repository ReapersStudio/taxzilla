import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/entities/user.dart';

part 'user_response.g.dart';

@JsonSerializable()
class UserResponse extends DataResponse<User> {
  UserResponse({
    super.message,
    super.data,
  });

  factory UserResponse.fromJson(Map<String, dynamic> json) =>
      _$UserResponseFromJson(json);
}
