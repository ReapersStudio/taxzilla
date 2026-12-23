import 'package:file_picker/file_picker.dart';
import 'package:get/get.dart';
import 'package:http_parser/http_parser.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';

enum CustomFileType {
  jpeg(
    contentType: 'image/jpeg',
    extension: '.jpeg',
    id: 'jpeg',
    fileType: FileType.image,
    thumbnail: AppAssets.jpg,
  ),
  jpg(
    id: 'jpg',
    contentType: 'image/jpeg',
    extension: '.jpg',
    fileType: FileType.image,
    thumbnail: AppAssets.jpg,
  ),
  png(
    id: 'png',
    contentType: 'image/png',
    extension: '.png',
    fileType: FileType.image,
    thumbnail: AppAssets.png,
  ),
  webp(
    id: 'webp',
    contentType: 'image/webp',
    extension: '.webp',
    fileType: FileType.image,
    thumbnail: AppAssets.file,
  ),
  doc(
    id: 'doc',
    contentType: 'application/msword',
    extension: '.doc',
    thumbnail: AppAssets.doc,
  ),
  docx(
    id: 'docx',
    contentType:
        'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
    extension: '.docx',
    thumbnail: AppAssets.doc,
  ),

  xls(
    id: 'xls',
    contentType: 'application/vnd.ms-excel',
    extension: '.xls',
    thumbnail: AppAssets.xls,
  ),
  xlsx(
    id: 'xlsx',
    contentType:
        'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
    extension: '.xlsx',
    thumbnail: AppAssets.xls,
  ),
  pdf(
    id: 'pdf',
    contentType: 'application/pdf',
    extension: '.pdf',
    thumbnail: AppAssets.pdf,
  ),
  pps(
    id: 'pps',
    contentType: 'application/vnd.ms-powerpoint',
    extension: '.pps',
    thumbnail: AppAssets.pdf,
  ),
  ppt(
    id: 'ppt',
    contentType: 'application/vnd.ms-powerpoint',
    extension: '.ppt',
    thumbnail: AppAssets.ppt,
  ),
  pptx(
    id: 'pptx',
    contentType:
        'application/vnd.openxmlformats-officedocument.presentationml.presentation',
    extension: '.pptx',
    thumbnail: AppAssets.ppt,
  ),
  txt(
    id: 'txt',
    contentType: 'text/plain',
    extension: '.txt',
    thumbnail: AppAssets.txt,
  ),
  mp4(
    id: 'mp4',
    contentType: 'video/mp4',
    extension: '.mp4',
    thumbnail: AppAssets.mp4,
  ),
  mp3(
    id: 'mp3',
    contentType: 'audio/mpeg',
    extension: '.mp3',
    thumbnail: AppAssets.mp3,
  ),
  json(
    id: 'json',
    contentType: 'application/json',
    extension: '.json',
    thumbnail: AppAssets.file,
  ),
  xml(
    id: 'xml',
    contentType: 'application/xml',
    extension: '.xml',
    thumbnail: AppAssets.file,
  ),
  yml(
    id: 'yml',
    contentType: 'application/x-yaml',
    extension: '.yml',
    thumbnail: AppAssets.file,
  ),
  yaml(
    id: 'yaml',
    contentType: 'application/x-yaml',
    extension: '.yaml',
    thumbnail: AppAssets.file,
  ),
  csv(
    id: 'csv',
    contentType: 'text/csv',
    extension: '.csv',
    thumbnail: AppAssets.csv,
  ),
  odt(
    id: 'odt',
    contentType: 'application/vnd.oasis.opendocument.text',
    extension: '.odt',
    thumbnail: AppAssets.file,
  ),
  ods(
    id: 'ods',
    contentType: 'application/vnd.oasis.opendocument.spreadsheet',
    extension: '.ods',
    thumbnail: AppAssets.file,
  ),
  odp(
    id: 'odp',
    contentType: 'application/vnd.oasis.opendocument.presentation',
    extension: '.odp',
    thumbnail: AppAssets.file,
  ),
  rar(
    id: 'rar',
    contentType: 'application/vnd.rar',
    extension: '.rar',
    thumbnail: AppAssets.rar,
  ),
  zip(
    id: 'zip',
    contentType: 'application/zip',
    extension: '.zip',
    thumbnail: AppAssets.zip,
  ),
  wps(
    id: 'wps',
    contentType: 'application/vnd.ms-works',
    extension: '.wps',
    thumbnail: AppAssets.ppt,
  );

  const CustomFileType({
    required this.contentType,
    required this.extension,
    required this.thumbnail,
    required this.id,
    this.fileType = FileType.custom,
  });

  final String id;
  final String contentType;
  final String extension;
  final String thumbnail;
  final FileType fileType;
}

extension CustomFileTypeConvertor on String? {
  CustomFileType? toCustomFileType() => this == null
      ? null
      : CustomFileType.values.firstWhereOrNull((e) => e.id == this);

  CustomFileType? get toCustomFileTypeFromContentType => this == null
      ? null
      : CustomFileType.values.firstWhereOrNull((e) => e.contentType == this);
}

extension FileTypeToMediaType on CustomFileType {
  MediaType toMediaType() {
    String type = contentType.substring(0, contentType.indexOf('/'));

    return MediaType(type, id);
  }
}
