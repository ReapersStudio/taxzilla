import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/options/domain/entities/vendor_type.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'vendor_type_response.g.dart';

@JsonSerializable()
class VendorTypeResponse extends DataResponse<VendorType> {
  VendorTypeResponse({
    super.message,
    super.data,
  });

  factory VendorTypeResponse.fromJson(Map<String, dynamic> json) =>
      _$VendorTypeResponseFromJson(json);
}
