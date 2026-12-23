import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/services/domain/entities/required_docs/required_docs_data.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'get_required_docs_response.g.dart';

@JsonSerializable()
class GetRequiredDocsResponse extends DataResponse<RequiredDocsData> {
  GetRequiredDocsResponse({
    super.message,
    super.data,
  });

  factory GetRequiredDocsResponse.fromJson(Map<String, dynamic> json) =>
      _$GetRequiredDocsResponseFromJson(json);
}
