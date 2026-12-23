import 'package:json_annotation/json_annotation.dart';

part 'reason.g.dart';

@JsonSerializable()
class Reason {
  @JsonKey(name: '_id')
  String id;
  String? reason;
  String? type;
  bool? isActive;
  String? createdBy;
  DateTime? createdAt;
  DateTime? updatedAt;

  Reason({
    required this.id,
    this.reason,
    this.type,
    this.isActive,
    this.createdBy,
    this.createdAt,
    this.updatedAt,
  });

  factory Reason.fromJson(Map<String, dynamic> json) => _$ReasonFromJson(json);
}
