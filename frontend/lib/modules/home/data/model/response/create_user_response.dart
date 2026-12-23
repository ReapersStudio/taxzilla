import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/shared/domain/entities/user.dart';

part 'create_user_response.g.dart';

@JsonSerializable()
class CreateUserResponse {
  User? user;
  dynamic createUserResult;
  dynamic signUpResult;

  CreateUserResponse({this.user, this.createUserResult, this.signUpResult});

  factory CreateUserResponse.fromJson(Map<String, dynamic> json) =>
      _$CreateUserResponseFromJson(json);
}
