import 'package:json_annotation/json_annotation.dart';

part 'code_delivery_details.g.dart';

@JsonSerializable()
class CodeDeliveryDetails {
  @JsonKey(name: 'AttributeName')
  String? attributeName;

  @JsonKey(name: 'DeliveryMedium')
  String? deliveryMedium;

  @JsonKey(name: 'Destination')
  String? destination;

  CodeDeliveryDetails({
    this.attributeName,
    this.deliveryMedium,
    this.destination,
  });

  factory CodeDeliveryDetails.fromJson(Map<String, dynamic> json) =>
      _$CodeDeliveryDetailsFromJson(json);
}
