import 'package:json_annotation/json_annotation.dart';

part 'vendor_type_permission.g.dart';

@JsonSerializable()
class VendorTypePermission {
  bool? access;
  bool? createVendorType;
  bool? viewVendorTypes;
  bool? editVendorType;
  bool? deactivateVendorType;
  bool? activateVendorType;

  VendorTypePermission({
    this.access,
    this.createVendorType,
    this.viewVendorTypes,
    this.editVendorType,
    this.deactivateVendorType,
    this.activateVendorType,
  });

  factory VendorTypePermission.fromJson(Map<String, dynamic> json) =>
      _$VendorTypePermissionFromJson(json);
}
