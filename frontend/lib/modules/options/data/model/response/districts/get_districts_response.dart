import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/options/domain/entities/district.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'get_districts_response.g.dart';

@JsonSerializable()
class GetDistrictsResponse extends DataResponse<List<District>> {
  GetDistrictsResponse({
    super.message,
    super.data,
  });

  factory GetDistrictsResponse.fromJson(Map<String, dynamic> json) =>
      _$GetDistrictsResponseFromJson(json);

}
