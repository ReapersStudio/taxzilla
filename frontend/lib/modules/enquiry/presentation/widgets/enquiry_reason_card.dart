import 'package:flutter/widgets.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/domain/entities/reason.dart';
import 'package:taxzilla_app/modules/options/domain/resources/reason_type.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/reasons/widgets/reasons_labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';

class EnquiryReasonCard extends StatelessWidget {
  final TextFieldState enquiryReasonDropdownState;
  final TextFieldState enquiryReasonState;
  final Reason? selectedEnquiryReason;
  final Function(Reason?) onSelectEnquiryReason;

  const EnquiryReasonCard({
    super.key,
    required this.enquiryReasonDropdownState,
    required this.enquiryReasonState,
    required this.selectedEnquiryReason,
    required this.onSelectEnquiryReason,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ReasonsLabeledDropdown(
          hint: 'Select Reason',
          labelName: TrConstants.reason.tr,
          dropdownState: enquiryReasonDropdownState,
          selectedValue: selectedEnquiryReason,
          isRequired: true,
          type: ReasonType.enquiryCancelled,
          onSelected: onSelectEnquiryReason,
        ),
        if (selectedEnquiryReason?.reason == 'Other') ...[
          16.vspace,
          LabeledTextField(
            keyboardType: TextInputType.multiline,
            labelName: TrConstants.customReason.tr,
            fieldHintText: TrConstants.enterTheReason.tr,
            textFieldState: enquiryReasonState,
            isRequired: true,
            minLines: 3,
            maxLines: 3,
          ),
        ]
      ],
    );
  }
}
