import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/options/domain/entities/vendor_type.dart';

part 'vendor_type_data.g.dart';


@JsonSerializable()
class VendorTypeData {
  List<VendorType>? items;
  int? total;
  int? page;
  int? limit;

  VendorTypeData({this.items, this.total, this.page, this.limit});

  factory VendorTypeData.fromJson(Map<String,dynamic>json)=>_$VendorTypeDataFromJson(json);
}
