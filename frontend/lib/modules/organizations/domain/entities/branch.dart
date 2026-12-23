import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/address.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/contact_number.dart';

part 'branch.g.dart';

@JsonSerializable(explicitToJson: true)
class Branch {
  @JsonKey(name: '_id')
  final String id;
  final int? totalEmployees;
  final String? name;
  final String? description;
  final String? email;
  final Address? address;
  final List<ContactNumber>? contactNumbers;
  final bool? isActive;
  final String? createdAt;
  final String? updatedAt;

  const Branch({
    required this.id,
    this.totalEmployees,
    this.name,
    this.description,
    this.email,
    this.address,
    this.contactNumbers,
    this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  factory Branch.fromJson(Map<String, dynamic> json) => _$BranchFromJson(json);
}
