import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/document/domain/entities/document.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'document_response.g.dart';

@JsonSerializable()
class DocumentResponse extends DataResponse<Document> {
  DocumentResponse({
    super.message,
    super.data,
  });

  factory DocumentResponse.fromJson(Map<String, dynamic> json) =>
      _$DocumentResponseFromJson(json);
}
