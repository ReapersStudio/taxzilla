import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/domain/entities/reason.dart';
import 'package:taxzilla_app/modules/options/domain/resources/reason_type.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/reasons/widgets/reasons_labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/custom_switch.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';

class IsCancelledLayout extends StatelessWidget {
  final TextFieldState reasonDropdownState;
  final TextFieldState reasonState;
  final Reason? selectedReason;
  final Function(Reason?) onSelectReason;
  final bool isCancelled;
  final Function(bool) onChangeIsCancelled;

  const IsCancelledLayout({
    super.key,
    required this.reasonDropdownState,
    required this.reasonState,
    required this.selectedReason,
    required this.onSelectReason,
    required this.isCancelled,
    required this.onChangeIsCancelled,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomSwitch(
          value: isCancelled,
          onChangedValue: onChangeIsCancelled,
          labelText: 'Is Cancelled',
        ),
        16.vspace,
        if (isCancelled) ...[
          ReasonsLabeledDropdown(
            hint: 'Select Reason',
            labelName: TrConstants.reason.tr,
            dropdownState: reasonDropdownState,
            selectedValue: selectedReason,
            isRequired: true,
            type: ReasonType.jobCancelled,
            onSelected: onSelectReason,
          ),
          if (selectedReason?.reason == 'Other') ...[
            16.vspace,
            LabeledTextField(
              keyboardType: TextInputType.multiline,
              labelName: TrConstants.customReason.tr,
              fieldHintText: TrConstants.enterTheReason.tr,
              textFieldState: reasonState,
              isRequired: true,
              minLines: 3,
              maxLines: 3,
            ),
          ]
        ]
      ],
    );
  }
}
