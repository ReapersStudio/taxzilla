import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/passwords/domain/entities/password_site.dart';
import 'package:taxzilla_app/modules/passwords/presentation/controllers/password_sites_dropdown_controller.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/multi_select_labeled_dropdown.dart';

class PasswordSitesMultiDropdown
    extends GetView<PasswordSitesDropdownController> {
  final String labelName;
  final String hint;
  final TextFieldState dropdownState;
  final List<PasswordSite>? selectedValues;
  final Function(PasswordSite?) onSelected;
  final bool isRequired;
  final bool enabled;
  final bool showLabelName;

  const PasswordSitesMultiDropdown({
    super.key,
    required this.labelName,
    required this.hint,
    required this.dropdownState,
    required this.onSelected,
    this.selectedValues,
    this.isRequired = false,
    this.showLabelName = true,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => MultiSelectLabeledDropdown(
        hint: hint,
        labelName: labelName,
        showLabelName: showLabelName,
        isRequired: isRequired,
        enabled: enabled,
        dropDownState: dropdownState,
        isLoading: controller.isFetchingPasswordSites.value,
        selectedValues:
            selectedValues?.map((e) => e.toLabeledDropdownValue()).toList(),
        items: controller.passwordSites
            .map((e) => e.toLabeledDropdownValue())
            .toList(),
        onSelected: (id) => onSelected(controller.getPasswordSiteFromId(id)),
      ),
    );
  }
}
