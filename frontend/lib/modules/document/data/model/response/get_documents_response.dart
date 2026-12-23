import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/document/domain/entities/document.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'get_documents_response.g.dart';

@JsonSerializable()
class GetDocumentsResponse extends DataResponse<List<Document>> {
  GetDocumentsResponse({
    super.message,
    super.data,
  });

  factory GetDocumentsResponse.fromJson(Map<String, dynamic> json) =>
      _$GetDocumentsResponseFromJson(json);
}
