import 'package:get/get.dart';

enum DocumentType {
  folder(id: 'folder', name: 'Folder'),
  file(id: 'file', name: 'File');

  const DocumentType({
    required this.id,
    required this.name,
  });

  final String id;
  final String name;
}

extension DocumentTypeConverter on String? {
  DocumentType? toDocumentType() {
    return this == null
        ? null
        : DocumentType.values.firstWhereOrNull((e) => e.id == this);
  }
}
