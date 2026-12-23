import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'upsert_agent_response.g.dart';

@JsonSerializable()
class UpsertAgentResponse extends DataResponse {
  UpsertAgentResponse({
    super.message,
    super.data,
  });

  factory UpsertAgentResponse.fromJson(Map<String, dynamic> json) =>
      _$UpsertAgentResponseFromJson(json);
}
