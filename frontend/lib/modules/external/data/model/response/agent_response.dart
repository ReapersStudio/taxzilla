import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/entities/user_data.dart';

part 'agent_response.g.dart';

@JsonSerializable()
class AgentResponse extends DataResponse<UserData> {
  AgentResponse({
    super.message,
    super.data,
  });

  factory AgentResponse.fromJson(Map<String, dynamic> json) =>
      _$AgentResponseFromJson(json);
}
