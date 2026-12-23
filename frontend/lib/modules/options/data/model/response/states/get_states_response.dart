import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/options/domain/entities/state.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'get_states_response.g.dart';

@JsonSerializable()
class GetStatesResponse extends DataResponse<List<State>> {
  GetStatesResponse({
    super.message,
    super.data,
  });

  factory GetStatesResponse.fromJson(Map<String, dynamic> json) =>
      _$GetStatesResponseFromJson(json);

}
