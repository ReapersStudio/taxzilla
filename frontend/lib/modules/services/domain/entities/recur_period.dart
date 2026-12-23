import 'package:json_annotation/json_annotation.dart';

part 'recur_period.g.dart';

@JsonSerializable()
class RecurPeriod {
  String? type;
  String? period;

  RecurPeriod({
    this.type,
    this.period,
  });

  factory RecurPeriod.fromJson(Map<String, dynamic> json) =>
      _$RecurPeriodFromJson(json);

  Map<String, dynamic> toJson() => {
        if (period != null) 'period': period,
        if (type != null) 'type': type,
      };
}
