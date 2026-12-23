import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/permissions.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'get_permissions_response.g.dart';

@JsonSerializable()
class GetPermissionsResponse extends DataResponse<Permissions> {
  GetPermissionsResponse({
    super.data,
    super.message,
  });

  factory GetPermissionsResponse.fromJson(Map<String, dynamic> json) =>
      _$GetPermissionsResponseFromJson(json);
}
