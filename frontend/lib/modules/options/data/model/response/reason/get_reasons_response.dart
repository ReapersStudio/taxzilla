import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/options/domain/entities/reason.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'get_reasons_response.g.dart';

@JsonSerializable()
class GetReasonsResponse extends DataResponse<List<Reason>> {
  GetReasonsResponse({
    super.message,
    super.data,
  });

  factory GetReasonsResponse.fromJson(Map<String, dynamic> json) =>
      _$GetReasonsResponseFromJson(json);
}
