import 'package:taxzilla_app/modules/services/domain/entities/price.dart';

class UpdateServicePricingRequest {
  List<Price>? fees;
  Price? serviceCharge;
  Price? totalAmount;

  UpdateServicePricingRequest(
      {this.fees, this.serviceCharge, this.totalAmount});

  Map<String, dynamic> toJson() => {
        'fees': fees?.map((e) => e.toJson()).toList(),
        'serviceCharge': serviceCharge?.toJson(),
        'totalAmount': totalAmount?.toJson(),
      };
}
