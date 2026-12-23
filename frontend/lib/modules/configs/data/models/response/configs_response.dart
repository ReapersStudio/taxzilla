import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/modules/configs/domain/entities/configs.dart';

part 'configs_response.g.dart';

@JsonSerializable()
class ConfigsResponse extends DataResponse<Configs> {
  ConfigsResponse({
    super.message,
    super.data,
  });

  factory ConfigsResponse.fromJson(Map<String, dynamic> json) =>
      _$ConfigsResponseFromJson(json);
}
