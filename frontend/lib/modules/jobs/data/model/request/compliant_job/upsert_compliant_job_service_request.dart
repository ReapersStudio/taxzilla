import 'package:json_annotation/json_annotation.dart';

part 'upsert_compliant_job_service_request.g.dart';

@JsonSerializable(
    explicitToJson: true, includeIfNull: false, createToJson: true)
class UpsertCompliantJobServiceRequest {
  String? account;
  String? service;
  String? serviceFor;
  String? serviceRemark;
  DateTime? startAt;
  DateTime? dueAt;

  UpsertCompliantJobServiceRequest({
    this.account,
    this.service,
    this.serviceFor,
    this.serviceRemark,
    this.startAt,
    this.dueAt,
  });

  factory UpsertCompliantJobServiceRequest.fromJson(
          Map<String, dynamic> json) =>
      _$UpsertCompliantJobServiceRequestFromJson(json);

  Map<String, dynamic> toJson() =>
      _$UpsertCompliantJobServiceRequestToJson(this);
}
