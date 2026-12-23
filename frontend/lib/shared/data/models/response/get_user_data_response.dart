import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/shared/domain/entities/users_data.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'get_user_data_response.g.dart';

@JsonSerializable()
class GetUserDataResponse extends DataResponse<UsersData> {
  GetUserDataResponse({
    super.message,
    super.data,
  });

  factory GetUserDataResponse.fromJson(Map<String, dynamic> json) =>
      _$GetUserDataResponseFromJson(json);
}
