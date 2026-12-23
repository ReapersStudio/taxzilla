import 'package:json_annotation/json_annotation.dart';

part 'doc_type.g.dart';

@JsonSerializable()
class DocType {
  @JsonKey(name: '_id')
  String id;
  String? name;
  String? specimen;
  String? docFolder;
  bool? isActive;
  DateTime? createdAt;
  DateTime? updatedAt;

  DocType(
      {required this.id,
      this.name,
      this.specimen,
      this.docFolder,
      this.isActive,
      this.createdAt,
      this.updatedAt});

  factory DocType.fromJson(Map<String, dynamic> json) =>
      _$DocTypeFromJson(json);
}
