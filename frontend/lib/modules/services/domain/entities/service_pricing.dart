import 'package:extension_kit/extension_kit.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/services/data/model/pricing_textfields.dart';
import 'package:taxzilla_app/modules/services/domain/entities/price.dart';
import 'package:taxzilla_app/shared/domain/entities/base_user.dart';

part 'service_pricing.g.dart';

@JsonSerializable()
class ServicePricing {
  final List<Price>? fees;
  final Price? serviceCharge;
  final Price? totalAmount;
  final BaseUser? updatedBy;
  final DateTime? updatedOn;

  ServicePricing({
    this.fees,
    this.serviceCharge,
    this.totalAmount,
    this.updatedBy,
    this.updatedOn,
  });

  factory ServicePricing.fromJson(Map<String, dynamic> json) =>
      _$ServicePricingFromJson(json);

  List<PricingTextFields> toFees() {
    if (fees.isNullOrEmpty()) return [];

    return fees!.map((e) => e.toPricingTextFields).toList();
  }
}
