import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/passwords/domain/entities/password_site.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'password_site_response.g.dart';

@JsonSerializable()
class PasswordSiteResponse extends DataResponse<PasswordSite> {
  PasswordSiteResponse({
    super.message,
    super.data,
  });

  factory PasswordSiteResponse.fromJson(Map<String, dynamic> json) =>
      _$PasswordSiteResponseFromJson(json);
}
