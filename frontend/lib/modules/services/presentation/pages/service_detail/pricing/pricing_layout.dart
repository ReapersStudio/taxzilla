import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/services/data/model/pricing_textfields.dart';
import 'package:taxzilla_app/modules/services/domain/resources/currency.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section.dart';

class PricingLayout extends StatelessWidget {
  final String title;
  final Widget? trailing;
  final PricingTextFields textFields;
  final Function(String? id) onSelectCurrency;
  final Function(bool? value) onChangeGstIncluded;
  final Function(String? val)? onChangedCurrentAmount;
  final Function(String? val)? onChangedOriginalAmount;
  final bool showCloseButton;
  final Function()? onClose;

  const PricingLayout({
    super.key,
    required this.textFields,
    required this.onSelectCurrency,
    required this.onChangeGstIncluded,
    required this.title,
    this.trailing,
    this.onClose,
    this.onChangedCurrentAmount,
    this.onChangedOriginalAmount,
    this.showCloseButton = false,
  });

  @override
  Widget build(BuildContext context) {
    return Section(
      title: title,
      trailing: trailing,
      children: [
        LabeledTextField(
          labelName: TrConstants.name.tr,
          keyboardType: TextInputType.text,
          fieldHintText: TrConstants.name.tr,
          textFieldState: textFields.nameState,
          textCapitalization: TextCapitalization.words,
          textInputAction: TextInputAction.next,
        ),
        16.vspace,
        LabeledDropdown(
          dropDownState: textFields.currencyState,
          hint: TrConstants.currency.tr,
          enableSearch: false,
          requestFocusOnTap: false,
          selectedValue: LabeledDropdownValue(
            id: textFields.currency.id,
            name: textFields.currency.name,
          ),
          items: Currency.values
              .map((e) => LabeledDropdownValue(id: e.id, name: e.name))
              .toList(),
          onSelected: onSelectCurrency,
        ),
        16.vspace,
        LabeledTextField(
          labelName: TrConstants.originalAmount.tr,
          fieldHintText: TrConstants.originalAmount.tr,
          keyboardType: TextInputType.text,
          textFieldState: textFields.originalAmountState,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          textCapitalization: TextCapitalization.words,
          textInputAction: TextInputAction.next,
          onChanged: onChangedOriginalAmount,
        ),
        16.vspace,
        LabeledTextField(
          labelName: TrConstants.currentAmount.tr,
          fieldHintText: TrConstants.currentAmount.tr,
          keyboardType: TextInputType.text,
          textFieldState: textFields.currentAmountState,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          textCapitalization: TextCapitalization.words,
          textInputAction: TextInputAction.next,
          onChanged: onChangedCurrentAmount,
        ),
        16.vspace,
        // LabeledTextField(
        //   labelName: TrConstants.discountName.tr,
        //   fieldHintText: TrConstants.discountName.tr,
        //   keyboardType: TextInputType.text,
        //   textFieldState: textFields.discountNameState,
        //   textCapitalization: TextCapitalization.words,
        //   textInputAction: TextInputAction.next,
        // ),
        // 16.vspace,
        LabeledTextField(
          labelName: TrConstants.gst.tr,
          fieldHintText: TrConstants.gst.tr,
          keyboardType: TextInputType.text,
          textFieldState: textFields.gstState,
          textCapitalization: TextCapitalization.words,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          textInputAction: TextInputAction.next,
        ),
        16.vspace,
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Checkbox(
              value: textFields.isGstIncluded,
              onChanged: onChangeGstIncluded,
            ),
            16.hspace,
            Expanded(
              child: Text(
                TrConstants.isGstIncluded.tr,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
