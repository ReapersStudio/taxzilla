import 'dart:typed_data';

import 'package:taxzilla_app/modules/document/domain/resources/file_type.dart';

class CreateFile {
  final Uint8List file;
  final String fileName;
  final CustomFileType fileType;

  CreateFile({
    required this.file,
    required this.fileName,
    required this.fileType,
  });
}
