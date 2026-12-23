import 'package:json_annotation/json_annotation.dart';

part 'enquiry_permission.g.dart';

@JsonSerializable()
class EnquiryPermission {
  bool? access;
  bool? createEnquiry;
  bool? viewAllEnquiries;
  bool? viewOwnEnquiries;
  bool? editAllEnquiries;
  bool? editOwnEnquiries;
  bool? assignEmployee;
  bool? deactivateEnquiry;
  bool? activateEnquiry;

  EnquiryPermission({
    this.access,
    this.createEnquiry,
    this.viewAllEnquiries,
    this.viewOwnEnquiries,
    this.editAllEnquiries,
    this.editOwnEnquiries,
    this.assignEmployee,
    this.deactivateEnquiry,
    this.activateEnquiry,
  });

  factory EnquiryPermission.fromJson(Map<String, dynamic> json) =>
      _$EnquiryPermissionFromJson(json);
}
