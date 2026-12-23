import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/entities/user_data.dart';

part 'vendor_response.g.dart';

@JsonSerializable()
class VendorResponse extends DataResponse<UserData> {
  VendorResponse({
    super.message,
    super.data,
  });

  factory VendorResponse.fromJson(Map<String, dynamic> json) =>
      _$VendorResponseFromJson(json);
}
