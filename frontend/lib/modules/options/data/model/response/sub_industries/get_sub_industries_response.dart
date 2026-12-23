import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/options/domain/entities/sub_industry.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'get_sub_industries_response.g.dart';

@JsonSerializable()
class GetSubIndustriesResponse extends DataResponse<List<SubIndustry>> {
  GetSubIndustriesResponse({
    super.message,
    super.data,
  });

  factory GetSubIndustriesResponse.fromJson(Map<String, dynamic> json) =>
      _$GetSubIndustriesResponseFromJson(json);
}
