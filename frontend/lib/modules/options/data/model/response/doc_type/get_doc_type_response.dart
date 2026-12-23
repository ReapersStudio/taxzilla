import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/options/domain/entities/doc_type.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'get_doc_type_response.g.dart';

@JsonSerializable()
class GetDocTypeResponse extends DataResponse<List<DocType>> {
  GetDocTypeResponse({
    super.message,
    super.data,
  });
  factory GetDocTypeResponse.fromJson(Map<String, dynamic> json) =>
      _$GetDocTypeResponseFromJson(json);
}
