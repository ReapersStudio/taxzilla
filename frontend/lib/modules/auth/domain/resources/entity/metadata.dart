import 'package:json_annotation/json_annotation.dart';

part 'metadata.g.dart';

@JsonSerializable()
class Metadata {
  int? httpStatusCode;
  String? requestId;
  int? attempts;
  int? totalRetryDelay;

  Metadata({
    this.httpStatusCode,
    this.requestId,
    this.attempts,
    this.totalRetryDelay,
  });

  factory Metadata.fromJson(Map<String, dynamic> json) =>
      _$MetadataFromJson(json);
}
