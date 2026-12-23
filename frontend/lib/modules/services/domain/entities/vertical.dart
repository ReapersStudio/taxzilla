import 'package:json_annotation/json_annotation.dart';

part 'vertical.g.dart';

@JsonSerializable()
class Vertical {
  @JsonKey(name: '_id')
  String id;
  String? name;
  bool? isActive;
  DateTime? createdAt;
  DateTime? updatedAt;

  Vertical({
    required this.id,
    this.name,
    this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  factory Vertical.fromJson(Map<String, dynamic> json) =>
      _$VerticalFromJson(json);
}
