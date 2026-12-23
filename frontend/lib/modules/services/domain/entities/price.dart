import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/services/data/model/pricing_textfields.dart';
import 'package:taxzilla_app/modules/services/domain/resources/currency.dart';

part 'price.g.dart';

@JsonSerializable(createToJson: true)
class Price {
  String? name;
  String? currency;
  int? originalAmount;
  int? currentAmount;
  String? discountName;
  int? gst;
  bool? isGstIncluded;

  Price({
    this.name,
    this.currency,
    this.originalAmount,
    this.currentAmount,
    this.discountName,
    this.gst,
    this.isGstIncluded,
  });

  factory Price.fromJson(Map<String, dynamic> json) => _$PriceFromJson(json);

  Map<String, dynamic> toJson() => _$PriceToJson(this);

  PricingTextFields get toPricingTextFields {
    TextFieldState currencyState = TextFieldState();
    currencyState.controller.text =
        currency.toCurrency()?.name ?? Currency.rupees.name;

    TextFieldState currentAmountState = TextFieldState();
    currentAmountState.controller.text = currentAmount?.toString() ?? '';

    TextFieldState originalAmountState = TextFieldState();
    originalAmountState.controller.text = originalAmount?.toString() ?? '';

    TextFieldState discountNameState = TextFieldState();
    discountNameState.controller.text = discountName ?? '';

    TextFieldState gstState = TextFieldState();
    gstState.controller.text = gst?.toString() ?? '';

    TextFieldState nameState = TextFieldState();
    nameState.controller.text = name ?? '';

    return PricingTextFields(
      currency: currency.toCurrency() ?? Currency.rupees,
      currentAmountState: currentAmountState,
      discountNameState: discountNameState,
      gstState: gstState,
      isGstIncluded: isGstIncluded ?? false,
      nameState: nameState,
      originalAmountState: originalAmountState,
      currencyState: currencyState,
    );
  }
}
