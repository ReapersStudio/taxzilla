import 'package:json_annotation/json_annotation.dart';

part 'agent_permission.g.dart';

@JsonSerializable()
class AgentPermission {
  bool? access;
  bool? createAgent;
  bool? viewAgents;
  bool? editAgent;
  bool? deactivateAgent;
  bool? activateAgent;

  AgentPermission({
    this.access,
    this.createAgent,
    this.viewAgents,
    this.editAgent,
    this.deactivateAgent,
    this.activateAgent,
  });

  factory AgentPermission.fromJson(Map<String, dynamic> json) =>
      _$AgentPermissionFromJson(json);
}
