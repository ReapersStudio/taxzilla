import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/client/domain/entities/client.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'client_response.g.dart';

@JsonSerializable()
class ClientResponse extends DataResponse<Client> {
  ClientResponse({
    super.message,
    super.data,
  });

  factory ClientResponse.fromJson(Map<String, dynamic> json) =>
      _$ClientResponseFromJson(json);
}
