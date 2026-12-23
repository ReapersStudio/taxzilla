import 'package:flutter/widgets.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/domain/entities/reason.dart';
import 'package:taxzilla_app/modules/options/domain/resources/reason_type.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/reasons/widgets/reasons_labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';

class RejectRequestReasonCard extends StatelessWidget {
  final TextFieldState reasonDropdownState;
  final TextFieldState reasonState;
  final Reason? selectedReason;
  final ReasonType reasonType;
  final Function(Reason?) onSelectReason;

  const RejectRequestReasonCard({
    super.key,
    required this.reasonDropdownState,
    required this.reasonState,
    required this.selectedReason,
    required this.onSelectReason,
    required this.reasonType,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ReasonsLabeledDropdown(
          hint: 'Select Reason',
          labelName: TrConstants.reason.tr,
          dropdownState: reasonDropdownState,
          selectedValue: selectedReason,
          isRequired: true,
          type: reasonType,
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
      ],
    );
  }
}
