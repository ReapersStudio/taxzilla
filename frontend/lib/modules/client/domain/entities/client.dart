import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/external/domain/entities/agent.dart';
import 'package:taxzilla_app/shared/domain/entities/base_user.dart';
import 'package:taxzilla_app/shared/domain/entities/user.dart';

part 'client.g.dart';

@JsonSerializable()
class Client {
  @JsonKey(name: '_id')
  String id;
  bool? isActive;
  User? user;
  Agent? agent;
  BaseUser? cro;

  Client({
    required this.id,
    this.isActive,
    this.user,
    this.agent,
    this.cro,
  });

  factory Client.fromJson(Map<String, dynamic> json) => _$ClientFromJson(json);
}
