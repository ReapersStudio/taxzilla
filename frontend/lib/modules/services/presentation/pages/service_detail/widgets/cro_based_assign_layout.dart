import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employees/widgets/cros_labeled_dropdown.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employees/widgets/pros_labeled_dropdown.dart';
import 'package:taxzilla_app/modules/services/data/model/textfileds/cro_based_assign_to_textfield.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:uicons/uicons.dart';

class CroBasedAssignLayout extends StatelessWidget {
  final CroBasedAssignToTextfield textfields;
  final FilterUserData? selectedCro;
  final Function(FilterUserData? id) onSelectCro;
  final FilterUserData? selectedPro;
  final Function(FilterUserData? id) onSelectPro;
  final void Function() onAddCroBasedAssign;
  final String title;
  final bool showCloseButton;
  final bool showAddButton;
  final Function()? onClose;

  const CroBasedAssignLayout({
    super.key,
    required this.textfields,
    required this.onSelectCro,
    required this.onSelectPro,
    required this.selectedCro,
    required this.selectedPro,
    required this.onAddCroBasedAssign,
    required this.title,
    this.onClose,
    this.showCloseButton = false,
    this.showAddButton = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: Get.theme.textTheme.titleMedium,
            ),
            if (showCloseButton)
              IconButton(
                onPressed: onClose,
                icon: Icon(UIcons.regularRounded.cross_small),
              ),
          ],
        ),
        16.vspace,
        CrosLabeledDropdown(
          labelName: TrConstants.cro.tr,
          dropdownState: textfields.croState,
          hint: TrConstants.selectCro.tr,
          selectedValue: selectedCro,
          onSelected: onSelectCro,
        ),
        16.vspace,
        ProsLabeledDropdown(
          labelName: TrConstants.pro.tr,
          dropdownState: textfields.proState,
          hint: TrConstants.selectPro.tr,
          selectedValue: selectedPro,
          onSelected: onSelectPro,
        ),
        16.vspace,
        if (showAddButton) ...[
          Padding(
            padding: 16.allPadding,
            child: PrimaryButton.small(
              label: 'Add',
              onPressed: onAddCroBasedAssign,
            ),
          ),
        ]
      ],
    );
  }
}
