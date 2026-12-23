import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/entities/user.dart';

part 'get_users_response.g.dart';

@JsonSerializable()
class GetUsersResponse extends DataResponse<List<User>> {
  GetUsersResponse({
    super.message,
    super.data,
  });

  factory GetUsersResponse.fromJson(Map<String, dynamic> json) =>
      _$GetUsersResponseFromJson(json);
}
