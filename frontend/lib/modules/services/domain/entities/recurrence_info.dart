import 'package:json_annotation/json_annotation.dart';

part 'recurrence_info.g.dart';

@JsonSerializable()
class RecurrenceInfo {
  DateTime? nextRecurrence;
  DateTime? nextRecurrenceDueDate;

  RecurrenceInfo({
    this.nextRecurrence,
    this.nextRecurrenceDueDate,
  });

  factory RecurrenceInfo.fromJson(Map<String, dynamic> json) =>
      _$RecurrenceInfoFromJson(json);
}
