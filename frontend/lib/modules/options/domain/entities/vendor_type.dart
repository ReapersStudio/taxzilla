import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/shared/domain/entities/base_user.dart';
part 'vendor_type.g.dart';

@JsonSerializable()
class VendorType {
  @JsonKey(name: '_id')
  final String id;
  final String? name;
  final BaseUser? createdBy;
  final int? totalVendors;
  final bool? isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const VendorType({
    required this.id,
    this.name,
    this.createdBy,
    this.createdAt,
    this.totalVendors,
    this.updatedAt,
    this.isActive,
  });

  factory VendorType.fromJson(Map<String, dynamic> json) =>
      _$VendorTypeFromJson(json);
}
