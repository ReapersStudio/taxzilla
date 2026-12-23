import 'package:json_annotation/json_annotation.dart';

part 'due_date.g.dart';

@JsonSerializable(createToJson: true)
class DueDate {
  String? type;
  String? dayOfMonth;

  DueDate({this.type, this.dayOfMonth});

  factory DueDate.fromJson(Map<String, dynamic> json) =>
      _$DueDateFromJson(json);

  Map<String, dynamic> toJson() => _$DueDateToJson(this);
}
