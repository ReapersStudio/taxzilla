import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/passwords/domain/entities/password_sites_data.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'get_password_sites_response.g.dart';

@JsonSerializable()
class GetPasswordSitesResponse extends DataResponse<PasswordSitesData> {
  GetPasswordSitesResponse({
    super.message,
    super.data,
  });
  factory GetPasswordSitesResponse.fromJson(Map<String, dynamic> json) =>
      _$GetPasswordSitesResponseFromJson(json);
}
