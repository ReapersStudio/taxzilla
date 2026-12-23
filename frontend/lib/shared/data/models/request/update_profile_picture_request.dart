import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:taxzilla_app/modules/document/domain/resources/file_type.dart';

class UpdateProfilePictureRequest {
  Uint8List file;
  String fileName;
  final CustomFileType fileType;
  String id;

  UpdateProfilePictureRequest({
    required this.file,
    required this.fileName,
    required this.id,
    required this.fileType,
  });

  FormData toFormData() {
    return FormData.fromMap(
      {
        'profilePicture': MultipartFile.fromBytes(
          file,
          filename: fileName,
          contentType: fileType.toMediaType(),
        ),
      },
    );
  }
}
