import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';

part 'base_user.g.dart';

@JsonSerializable(createToJson: true)
class BaseUser {
  @JsonKey(name: '_id')
  String id;
  Name? name;
  String? profilePicture;

  BaseUser({required this.id, this.name, this.profilePicture});

  factory BaseUser.fromJson(Map<String, dynamic> json) =>
      _$BaseUserFromJson(json);

  Map<String, dynamic> toJson() => _$BaseUserToJson(this);

  FilterUserData toFilterUserData() => FilterUserData(
      id: id, name: name.fullName, profilePicture: profilePicture);
}
