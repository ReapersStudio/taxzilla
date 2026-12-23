import 'package:json_annotation/json_annotation.dart';

part 'document_permission.g.dart';

@JsonSerializable()
class DocumentPermission {
  bool? access;
  bool? createDocument;
  bool? viewDocuments;
  bool? editDocument;
  bool? deactivateDocument;
  bool? activateDocument;

  DocumentPermission({
    this.access,
    this.createDocument,
    this.viewDocuments,
    this.editDocument,
    this.deactivateDocument,
    this.activateDocument,
  });

  factory DocumentPermission.fromJson(Map<String, dynamic> json) =>
      _$DocumentPermissionFromJson(json);
}
