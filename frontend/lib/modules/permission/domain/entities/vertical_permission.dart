import 'package:json_annotation/json_annotation.dart';

part 'vertical_permission.g.dart';

@JsonSerializable()
class VerticalPermission {
  bool? access;
  bool? createVertical;
  bool? viewVerticals;
  bool? editVertical;
  bool? deactivateVertical;
  bool? activateVertical;

  VerticalPermission({
    this.access,
    this.createVertical,
    this.viewVerticals,
    this.editVertical,
    this.deactivateVertical,
    this.activateVertical,
  });

  factory VerticalPermission.fromJson(Map<String, dynamic> json) =>
      _$VerticalPermissionFromJson(json);
}
