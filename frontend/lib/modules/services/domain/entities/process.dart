import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/services/domain/entities/cro_based_assign_to.dart';
import 'package:taxzilla_app/modules/services/domain/entities/recur_at.dart';
import 'package:taxzilla_app/shared/domain/entities/base_user.dart';

part 'process.g.dart';

@JsonSerializable()
class Process {
  String? assignType;
  BaseUser? assignTo;
  List<CroBasedAssignTo>? croBasedAssignTo;
  String? name;
  RecurAt? dueAt;

  Process({
    this.assignType,
    this.assignTo,
    this.croBasedAssignTo,
    this.name,
    this.dueAt,
  });

  factory Process.fromJson(Map<String, dynamic> json) =>
      _$ProcessFromJson(json);

  Map<String, dynamic> toJson() => {
        'assignType': assignType,
        'assignTo': assignTo?.id,
        'croBasedAssignTo': croBasedAssignTo?.map((e) => e.toJson()).toList(),
        'name': name,
        'dueAt': dueAt?.toJson(),
      };
}
