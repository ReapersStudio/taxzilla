import 'package:json_annotation/json_annotation.dart';

part 'vendor_permission.g.dart';

@JsonSerializable()
class VendorPermission {
  bool? access;
  bool? createVendor;
  bool? viewVendors;
  bool? editVendor;
  bool? deactivateVendor;
  bool? activateVendor;

  VendorPermission({
    this.access,
    this.createVendor,
    this.viewVendors,
    this.editVendor,
    this.deactivateVendor,
    this.activateVendor,
  });

  factory VendorPermission.fromJson(Map<String, dynamic> json) =>
      _$VendorPermissionFromJson(json);
}
