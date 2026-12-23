import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/services/domain/entities/vertical.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'verticals_response.g.dart';

@JsonSerializable()
class VerticalResponse extends DataResponse<Vertical> {
  VerticalResponse({
    super.message,
    super.data,
  });

  factory VerticalResponse.fromJson(Map<String, dynamic> json) =>
      _$VerticalResponseFromJson(json);
}
