import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/options/domain/entities/industry.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'industries_response.g.dart';

@JsonSerializable()
class IndustryResponse extends DataResponse<Industry> {
  IndustryResponse({
    super.message,
    super.data,
  });

  factory IndustryResponse.fromJson(Map<String, dynamic> json) =>
      _$IndustryResponseFromJson(json);
}
