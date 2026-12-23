import 'package:json_annotation/json_annotation.dart';

part 'industry.g.dart';

@JsonSerializable()
class Industry {
  @JsonKey(name: '_id')
  String id;
  String? name;
  bool? isActive;
  DateTime? createdAt;
  DateTime? updatedAt;

  Industry({
    required this.id,
    this.name,
    this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  factory Industry.fromJson(Map<String, dynamic> json) =>
      _$IndustryFromJson(json);
}
