import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/contact_number.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';

part 'create_user_request.g.dart';

@JsonSerializable(createToJson: true, explicitToJson: true)
class CreateUserRequest {
  final Name name;
  final ContactNumber contactNumber;
  final String? email;
  final String? referredBy;

  CreateUserRequest({
    required this.contactNumber,
    required this.name,
    this.email,
    this.referredBy,
  });

  factory CreateUserRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateUserRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreateUserRequestToJson(this);
}
