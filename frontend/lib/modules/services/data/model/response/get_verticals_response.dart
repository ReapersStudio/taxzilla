import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/services/domain/entities/vertical.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'get_verticals_response.g.dart';

@JsonSerializable()
class GetVerticalsResponse extends DataResponse<List<Vertical>> {
  GetVerticalsResponse({
    super.message,
    super.data,
  });

  factory GetVerticalsResponse.fromJson(Map<String, dynamic> json) =>
      _$GetVerticalsResponseFromJson(json);
}
