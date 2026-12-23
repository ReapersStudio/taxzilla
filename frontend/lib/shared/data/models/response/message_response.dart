import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'message_response.g.dart';

@JsonSerializable()
class MessageResponse extends DataResponse {
  MessageResponse({
    super.message,
    super.data,
  });

  factory MessageResponse.fromJson(Map<String, dynamic> json) =>
      _$MessageResponseFromJson(json);
}
