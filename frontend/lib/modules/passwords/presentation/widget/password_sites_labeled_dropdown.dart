import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/passwords/domain/entities/password_site.dart';
import 'package:taxzilla_app/modules/passwords/presentation/controllers/password_sites_dropdown_controller.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';

class PasswordSitesLabeledDropdown
    extends GetView<PasswordSitesDropdownController> {
  final String labelName;
  final String hint;
  final TextFieldState dropdownState;
  final PasswordSite? selectedValue;
  final Function(PasswordSite?) onSelected;
  final Function()? onClear;
  final bool isRequired;
  final bool enabled;
  final bool showLabelName;

  const PasswordSitesLabeledDropdown({
    super.key,
    required this.labelName,
    required this.hint,
    required this.dropdownState,
    required this.onSelected,
    this.onClear,
    this.selectedValue,
    this.isRequired = false,
    this.showLabelName = true,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => LabeledDropdown(
        hint: hint,
        labelName: labelName,
        showLabelName: showLabelName,
        isRequired: isRequired,
        enabled: enabled,
        dropDownState: dropdownState,
        onClear: onClear,
        isLoading: controller.isFetchingPasswordSites.value,
        selectedValue: selectedValue == null
            ? null
            : LabeledDropdownValue(
                id: selectedValue!.id,
                name: selectedValue!.title,
              ),
        showTrailingIcon:
            !controller.isFetchingPasswordSites.value && selectedValue != null,
        items: controller.passwordSites
            .map((e) => LabeledDropdownValue(id: e.id, name: e.title))
            .toList(),
        onSelected: (id) => onSelected(controller.getPasswordSiteFromId(id)),
      ),
    );
  }
}
