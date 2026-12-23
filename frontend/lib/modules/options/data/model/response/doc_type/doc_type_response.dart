import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/options/domain/entities/doc_type.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'doc_type_response.g.dart';

@JsonSerializable()
class DocTypeResponse extends DataResponse<DocType> {
  DocTypeResponse({
    super.message,
    super.data,
  });

  factory DocTypeResponse.fromJson(Map<String, dynamic> json) =>
      _$DocTypeResponseFromJson(json);
}
