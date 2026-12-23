import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:taxzilla_app/modules/services/domain/entities/price.dart';
import 'package:taxzilla_app/modules/services/domain/resources/currency.dart';

class PricingTextFields {
  TextFieldState nameState;
  Currency currency;
  TextFieldState currencyState;
  TextFieldState originalAmountState;
  TextFieldState currentAmountState;
  TextFieldState discountNameState;
  TextFieldState gstState;
  bool isGstIncluded;

  PricingTextFields({
    required this.nameState,
    required this.currency,
    required this.currencyState,
    required this.originalAmountState,
    required this.currentAmountState,
    required this.discountNameState,
    required this.gstState,
    required this.isGstIncluded,
  });

  Price toPrice() => Price(
        currency: currency.id,
        currentAmount: int.tryParse(currentAmountState.controller.text),
        discountName: discountNameState.controller.text,
        gst: gstState.controller.text.isEmpty
            ? null
            : int.tryParse(gstState.controller.text),
        isGstIncluded: isGstIncluded,
        name: nameState.controller.text,
        originalAmount: int.tryParse(originalAmountState.controller.text),
      );

  int? get originalAmount => int.tryParse(originalAmountState.controller.text);
  int? get currentAmount => int.tryParse(currentAmountState.controller.text);
}

extension PricingTextFieldsConvertor on List<PricingTextFields> {
  int? get totalOriginalAmount {
    int amount = 0;

    for (var e in this) {
      final val = int.tryParse(e.originalAmountState.controller.text);
      if (val == null) continue;

      amount += val;
    }

    return amount;
  }

  int? get totalCurrentAmount {
    int amount = 0;

    for (var e in this) {
      final val = int.tryParse(e.currentAmountState.controller.text);
      if (val == null) continue;

      amount += val;
    }

    return amount;
  }
}
