import 'package:json_annotation/json_annotation.dart';

part 'recur_at.g.dart';

@JsonSerializable()
class RecurAt {
  String? type;
  int? interval;
  List<int>? dayOfWeek;
  int? dayOfMonth;
  int? dayOfYear;
  int? weekOfMonth;
  int? monthOfQuarter;
  int? monthOfHalfYearly;
  int? monthOfYear;
  DateTime? day;

  RecurAt({
    this.type,
    this.interval,
    this.dayOfWeek,
    this.dayOfMonth,
    this.dayOfYear,
    this.day,
    this.monthOfYear,
    this.weekOfMonth,
    this.monthOfHalfYearly,
    this.monthOfQuarter,
  });

  factory RecurAt.fromJson(Map<String, dynamic> json) =>
      _$RecurAtFromJson(json);

  Map<String, dynamic> toJson() => {
        if (type != null) 'type': type,
        if (interval != null) 'interval': interval,
        if (dayOfWeek != null) 'dayOfWeek': dayOfWeek,
        if (dayOfMonth != null) 'dayOfMonth': dayOfMonth,
        if (dayOfYear != null) 'dayOfYear': dayOfYear,
        if (weekOfMonth != null) 'weekOfMonth': weekOfMonth,
        if (monthOfQuarter != null) 'monthOfQuarter': monthOfQuarter,
        if (monthOfHalfYearly != null) 'monthOfHalfYearly': monthOfHalfYearly,
        if (monthOfYear != null) 'monthOfYear': monthOfYear,
        if (day != null) 'day': day!.toLocal().toIso8601String(),
      };
}
