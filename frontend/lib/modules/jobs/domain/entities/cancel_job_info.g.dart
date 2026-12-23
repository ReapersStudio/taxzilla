// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cancel_job_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CancelJobInfo _$CancelJobInfoFromJson(Map<String, dynamic> json) =>
    CancelJobInfo(
      reason: json['reason'] as String?,
      cancelledAt: json['cancelledAt'] == null
          ? null
          : DateTime.parse(json['cancelledAt'] as String),
      cancelledBy: json['cancelledBy'] == null
          ? null
          : BaseUser.fromJson(json['cancelledBy'] as Map<String, dynamic>),
      isCancelled: json['isCancelled'] as bool?,
    );
