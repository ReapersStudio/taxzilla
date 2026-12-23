import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'package:taxzilla_app/modules/document/data/model/request/create_file.dart';

class CreateFileRequest {
  final List<CreateFile> files;
  final String? account;
  final String? parent;

  CreateFileRequest({
    required this.files,
    this.account,
    this.parent,
  });

  FormData toFormData() {
    return FormData.fromMap({
      'files': convertToMultipartFiles(files),
      if (account != null) 'account': account,
      if (parent != null) 'parent': parent,
    });
  }
}

List<MultipartFile> convertToMultipartFiles(List<CreateFile> createFiles) {
  List<MultipartFile> multipartFiles = [];

  for (CreateFile createFile in createFiles) {
    multipartFiles.add(MultipartFile.fromBytes(
      createFile.file,
      filename: createFile.fileName,
      contentType: MediaType(
          createFile.fileType.contentType, createFile.fileType.extension),
    ));
  }

  return multipartFiles;
}
