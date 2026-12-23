import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/options/domain/entities/state.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'states_response.g.dart';

@JsonSerializable()
class StatesResponse extends DataResponse<State> {
  StatesResponse({
    super.message,
    super.data,
  });

  factory StatesResponse.fromJson(Map<String, dynamic> json) =>
      _$StatesResponseFromJson(json);
}
