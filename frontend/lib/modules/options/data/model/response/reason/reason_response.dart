import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/options/domain/entities/reason.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'reason_response.g.dart';

@JsonSerializable()
class ReasonResponse extends DataResponse<Reason> {
  ReasonResponse({
    super.message,
    super.data,
  });

  factory ReasonResponse.fromJson(Map<String, dynamic> json) =>
      _$ReasonResponseFromJson(json);
}
