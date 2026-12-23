import 'package:json_annotation/json_annotation.dart';

part 'read.g.dart';

@JsonSerializable()
class Read {
  bool? isRead;
  DateTime? readAt;

  Read({this.isRead, this.readAt});

  factory Read.fromJson(Map<String, dynamic> json) => _$ReadFromJson(json);
}
