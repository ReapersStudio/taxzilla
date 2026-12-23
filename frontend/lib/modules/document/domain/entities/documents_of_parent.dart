import 'package:taxzilla_app/modules/document/domain/entities/document.dart';

class DocumentsOfParent {
  String parentId;
  List<Document> documents;

  DocumentsOfParent({
    required this.parentId,
    required this.documents,
  });
}
