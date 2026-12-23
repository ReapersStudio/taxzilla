import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'get_document_download_link.g.dart';

@JsonSerializable()
class GetDocumentDownloadLink extends DataResponse<String> {
  GetDocumentDownloadLink({
    super.data,
    super.message,
  });

  factory GetDocumentDownloadLink.fromJson(Map<String, dynamic> json) =>
      _$GetDocumentDownloadLinkFromJson(json);
}
