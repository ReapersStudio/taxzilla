import 'package:json_annotation/json_annotation.dart';

part 'work_period.g.dart';

@JsonSerializable()
class WorkPeriod {
  DateTime? startAt;
  DateTime? endAt;

  WorkPeriod({this.startAt, this.endAt});

  factory WorkPeriod.fromJson(Map<String, dynamic> json) =>
      _$WorkPeriodFromJson(json);

  Map<String, dynamic> toJson() => {
        'startAt': startAt?.toLocal().toIso8601String(),
        'endAt': endAt?.toLocal().toIso8601String(),
      };
}
