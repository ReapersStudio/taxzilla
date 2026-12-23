import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/document/domain/entities/review.dart';
import 'package:taxzilla_app/shared/domain/entities/base_user.dart';

part 'document.g.dart';

@JsonSerializable()
class Document {
  @JsonKey(name: '_id')
  String id;
  String? name;
  String? parent;
  String? account;
  String? security;
  BaseUser? createdBy;
  String? docType;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? description;
  int? fileSize;
  String? fileType;
  Review? review;

  Document({
    required this.id,
    this.name,
    this.parent,
    this.account,
    this.security,
    this.createdBy,
    this.docType,
    this.createdAt,
    this.updatedAt,
    this.description,
    this.fileSize,
    this.fileType,
    this.review,
  });

  factory Document.fromJson(Map<String, dynamic> json) =>
      _$DocumentFromJson(json);
}
