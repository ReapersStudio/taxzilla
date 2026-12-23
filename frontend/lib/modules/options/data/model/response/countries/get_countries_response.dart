import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/options/domain/entities/country.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'get_countries_response.g.dart';

@JsonSerializable()
class GetCountriesResponse extends DataResponse<List<Country>> {
  GetCountriesResponse({
    super.message,
    super.data,
  });

  factory GetCountriesResponse.fromJson(Map<String, dynamic> json) =>
      _$GetCountriesResponseFromJson(json);

}
