import 'package:json_annotation/json_annotation.dart';

part 'reason_permission.g.dart';

@JsonSerializable()
class ReasonPermission {
  bool? access;
  bool? createReason;
  bool? viewReasons;
  bool? editReason;
  bool? deactivateReason;
  bool? activateReason;

  ReasonPermission({
    this.access,
    this.createReason,
    this.viewReasons,
    this.editReason,
    this.deactivateReason,
    this.activateReason,
  });

  factory ReasonPermission.fromJson(Map<String, dynamic> json) =>
      _$ReasonPermissionFromJson(json);
}
