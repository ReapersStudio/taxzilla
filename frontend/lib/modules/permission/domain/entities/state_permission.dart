import 'package:json_annotation/json_annotation.dart';

part 'state_permission.g.dart';

@JsonSerializable()
class StatePermission {
  bool? access;
  bool? createState;
  bool? viewStates;
  bool? editState;
  bool? deactivateState;
  bool? activateState;

  StatePermission({
    this.access,
    this.activateState,
    this.createState,
    this.deactivateState,
    this.editState,
    this.viewStates,
  });

  factory StatePermission.fromJson(Map<String, dynamic> json) =>
      _$StatePermissionFromJson(json);
}
