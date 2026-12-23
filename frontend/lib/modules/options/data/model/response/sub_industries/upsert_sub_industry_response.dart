import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'upsert_sub_industry_response.g.dart';

@JsonSerializable()
class UpsertSubIndustryResponse extends DataResponse {
  UpsertSubIndustryResponse({
    super.message,
    super.data,
  });

  factory UpsertSubIndustryResponse.fromJson(Map<String, dynamic> json) =>
      _$UpsertSubIndustryResponseFromJson(json);
}
