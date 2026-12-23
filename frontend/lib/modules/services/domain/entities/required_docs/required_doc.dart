import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/options/domain/entities/doc_type.dart';

part 'required_doc.g.dart';

@JsonSerializable()
class RequiredDoc {
  DocType? docType;
  String? note;
  bool? isMandatory;

  RequiredDoc({
    this.docType,
    this.note,
    this.isMandatory,
  });

  factory RequiredDoc.fromJson(Map<String, dynamic> json) =>
      _$RequiredDocFromJson(json);
}
