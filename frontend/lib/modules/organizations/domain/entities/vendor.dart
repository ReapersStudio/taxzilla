import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/options/domain/entities/vendor_type.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/contact_number.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/shared/domain/entities/base_user.dart';

part 'vendor.g.dart';

@JsonSerializable()
class Vendor {
  @JsonKey(name: '_id')
  String id;
  Name? name;
  BaseUser? createdBy;
  bool? isActive;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? profilePicture;
  String? email;
  ContactNumber? contactNumber;
  VendorType? vendorType;

  Vendor({
    required this.id,
    this.name,
    this.createdAt,
    this.isActive,
    this.updatedAt,
    this.profilePicture,
    this.email,
    this.contactNumber,
    this.vendorType,
  });

  factory Vendor.fromJson(Map<String, dynamic> json) => _$VendorFromJson(json);
}
