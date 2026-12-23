import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/shared/domain/entities/base_user.dart';

part 'cro_based_assign_to.g.dart';

@JsonSerializable(createToJson: true)
class CroBasedAssignTo {
  @JsonKey(name: '_id')
  final String? id;
  final BaseUser? cro;
  final BaseUser? pro;

  CroBasedAssignTo({
    this.id,
    this.cro,
    this.pro,
  });

  factory CroBasedAssignTo.fromJson(Map<String, dynamic> json) =>
      _$CroBasedAssignToFromJson(json);

  Map<String, dynamic> toJson() => _$CroBasedAssignToToJson(this);
}
