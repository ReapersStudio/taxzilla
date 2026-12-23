import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/domain/entities/reason.dart';
import 'package:taxzilla_app/modules/options/domain/resources/reason_type.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/reasons/widgets/reasons_labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';

class FollowUpReasonCard extends StatelessWidget {
  final TextFieldState followupReasonDropdownState;
  final TextFieldState followupReasonState;
  final Reason? selectedFollowUpReason;
  final Function(Reason?) onSelectFollowUpReason;

  const FollowUpReasonCard({
    super.key,
    required this.followupReasonDropdownState,
    required this.followupReasonState,
    this.selectedFollowUpReason,
    required this.onSelectFollowUpReason,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ReasonsLabeledDropdown(
          hint: 'Select Reason',
          labelName: TrConstants.reason.tr,
          dropdownState: followupReasonDropdownState,
          selectedValue: selectedFollowUpReason,
          isRequired: true,
          type: ReasonType.enquiryFollowup,
          onSelected: onSelectFollowUpReason,
        ),
        if (selectedFollowUpReason?.reason == 'Other') ...[
          16.vspace,
          LabeledTextField(
            keyboardType: TextInputType.multiline,
            labelName: TrConstants.customReason.tr,
            fieldHintText: TrConstants.enterTheReason.tr,
            textFieldState: followupReasonState,
            isRequired: true,
            minLines: 3,
            maxLines: 3,
          ),
        ],
      ],
    );
  }
}
