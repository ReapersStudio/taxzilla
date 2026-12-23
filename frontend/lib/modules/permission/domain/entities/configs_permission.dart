import 'package:json_annotation/json_annotation.dart';

part 'configs_permission.g.dart';

@JsonSerializable()
class ConfigsPermission {
  bool? access;
  bool? editQuoteOfTheDay;
  bool? editPrefixes;
  bool? manageTaskStatus;
  bool? editRoles;

  ConfigsPermission({
    this.access,
    this.editPrefixes,
    this.editRoles,
    this.editQuoteOfTheDay,
    this.manageTaskStatus,
  });

  factory ConfigsPermission.fromJson(Map<String, dynamic> json) =>
      _$ConfigsPermissionFromJson(json);
}
