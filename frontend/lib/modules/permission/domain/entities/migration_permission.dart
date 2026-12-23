import 'package:json_annotation/json_annotation.dart';

part 'migration_permission.g.dart';

@JsonSerializable()
class MigrationPermission {
  bool? access;

  MigrationPermission({
    this.access,
  });

  factory MigrationPermission.fromJson(Map<String, dynamic> json) =>
      _$MigrationPermissionFromJson(json);
}
