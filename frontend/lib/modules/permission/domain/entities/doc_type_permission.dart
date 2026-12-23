import 'package:json_annotation/json_annotation.dart';

part 'doc_type_permission.g.dart';

@JsonSerializable()
class DocTypePermission {
  bool? access;
  bool? createDocType;
  bool? viewDocTypes;
  bool? editDocType;
  bool? deactivateDocType;
  bool? activateDocType;

  DocTypePermission({
    this.access,
    this.createDocType,
    this.viewDocTypes,
    this.editDocType,
    this.deactivateDocType,
    this.activateDocType,
  });

  factory DocTypePermission.fromJson(Map<String, dynamic> json) =>
      _$DocTypePermissionFromJson(json);
}
