import 'package:json_annotation/json_annotation.dart';

part 'state.g.dart';

@JsonSerializable()
class State {
  @JsonKey(name: '_id')
  final String id;
  final String? name;
  final String? country;
  final bool? isActive;
  final String? createdAt;
  final String? updatedAt;

  const State({
    required this.id,
    this.name,
    this.country,
    this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  factory State.fromJson(Map<String, dynamic> json) => _$StateFromJson(json);
}
