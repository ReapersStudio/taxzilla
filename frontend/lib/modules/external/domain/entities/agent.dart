import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/contact_number.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/shared/domain/entities/base_user.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';

part 'agent.g.dart';

@JsonSerializable()
class Agent {
  @JsonKey(name: '_id')
  String id;
  Name? name;
  BaseUser? createdBy;
  bool? isActive;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? profilePicture;
  String? email;
  ContactNumber? contactNumber;

  Agent({
    required this.id,
    this.name,
    this.createdBy,
    this.isActive,
    this.createdAt,
    this.updatedAt,
    this.profilePicture,
    this.email,
    this.contactNumber,
  });

  factory Agent.fromJson(Map<String, dynamic> json) => _$AgentFromJson(json);

  FilterUserData toFilterUserData() => FilterUserData(
      id: id, name: name.fullName, profilePicture: profilePicture);
}
