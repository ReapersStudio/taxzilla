import 'package:json_annotation/json_annotation.dart';

part 'service_permission.g.dart';

@JsonSerializable()
class ServicePermission {
  bool? access;
  bool? createService;
  bool? viewServices;
  bool? editService;
  bool? approveService;
  bool? deactivateService;
  bool? activateService;

  ServicePermission({
    this.access,
    this.createService,
    this.viewServices,
    this.editService,
    this.approveService,
    this.deactivateService,
    this.activateService,
  });

  factory ServicePermission.fromJson(Map<String, dynamic> json) =>
      _$ServicePermissionFromJson(json);
}
