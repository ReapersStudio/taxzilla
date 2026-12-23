import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'upsert_vendors_response.g.dart';

@JsonSerializable()
class UpsertVendorResponse extends DataResponse {
  UpsertVendorResponse({
    super.data,
    super.message,
  });

  factory UpsertVendorResponse.fromJson(Map<String, dynamic> json) =>
      _$UpsertVendorResponseFromJson(json);
}
