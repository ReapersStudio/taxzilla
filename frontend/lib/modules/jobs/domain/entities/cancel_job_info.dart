import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/shared/domain/entities/base_user.dart';

part 'cancel_job_info.g.dart';

@JsonSerializable()
class CancelJobInfo {
  String? reason;
  bool? isCancelled;
  DateTime? cancelledAt;
  BaseUser? cancelledBy;

  CancelJobInfo({
    this.reason,
    this.cancelledAt,
    this.cancelledBy,
    this.isCancelled,
  });

  factory CancelJobInfo.fromJson(Map<String, dynamic> json) =>
      _$CancelJobInfoFromJson(json);
}
