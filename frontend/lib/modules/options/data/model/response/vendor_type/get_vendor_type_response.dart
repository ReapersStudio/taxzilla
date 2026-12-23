import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/options/domain/entities/vendor_type_data.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
part 'get_vendor_type_response.g.dart';

@JsonSerializable()
class GetVendorTypeResponse extends DataResponse<VendorTypeData>{
  GetVendorTypeResponse({
    super.message,
    super.data,
  });
  factory GetVendorTypeResponse.fromJson(Map<String, dynamic> json) =>
      _$GetVendorTypeResponseFromJson(json);
}

