import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/services/domain/entities/required_docs/required_doc.dart';

part 'required_docs_data.g.dart';

@JsonSerializable()
class RequiredDocsData {
  @JsonKey(name: '_id')
  String id;
  DateTime? createdAt;
  List<RequiredDoc>? documents;
  DateTime? updatedAt;
  String? updatedBy;

  RequiredDocsData({
    required this.id,
    this.createdAt,
    this.documents,
    this.updatedAt,
    this.updatedBy,
  });

  factory RequiredDocsData.fromJson(Map<String, dynamic> json) =>
      _$RequiredDocsDataFromJson(json);
}
