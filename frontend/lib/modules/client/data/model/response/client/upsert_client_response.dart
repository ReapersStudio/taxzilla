import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/client/domain/entities/client.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'upsert_client_response.g.dart';

@JsonSerializable()
class UpsertClientResponse extends DataResponse<Client> {
  UpsertClientResponse({
    super.message,
    super.data,
  });

  factory UpsertClientResponse.fromJson(Map<String, dynamic> json) =>
      _$UpsertClientResponseFromJson(json);
}
