import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';

part 'by.g.dart';

@JsonSerializable()
class By {
  @JsonKey(name: '_id')
  String id;
  Name? name;
  String? profilePicture;

  By({required this.id, this.name, this.profilePicture});

  factory By.fromJson(Map<String, dynamic> json) => _$ByFromJson(json);
}
