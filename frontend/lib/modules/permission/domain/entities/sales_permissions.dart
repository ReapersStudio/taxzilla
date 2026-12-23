import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/enquiry_permission.dart';

part 'sales_permissions.g.dart';

@JsonSerializable()
class SalesPermissions {
  EnquiryPermission? enquiry;

  SalesPermissions({this.enquiry});

  factory SalesPermissions.fromJson(Map<String, dynamic> json) =>
      _$SalesPermissionsFromJson(json);
}
