import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/options/domain/entities/sub_industry.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'sub_industry_response.g.dart';

@JsonSerializable()
class SubIndustryResponse extends DataResponse<SubIndustry> {
  SubIndustryResponse({
    super.message,
    super.data,
  });

  factory SubIndustryResponse.fromJson(Map<String, dynamic> json) =>
      _$SubIndustryResponseFromJson(json);
}
