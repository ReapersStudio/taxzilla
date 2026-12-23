import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/options/domain/entities/industry.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'get_industries_response.g.dart';

@JsonSerializable()
class GetIndustriesResponse extends DataResponse<List<Industry>> {
  GetIndustriesResponse({
    super.message,
    super.data,
  });

  factory GetIndustriesResponse.fromJson(Map<String, dynamic> json) =>
      _$GetIndustriesResponseFromJson(json);
}
