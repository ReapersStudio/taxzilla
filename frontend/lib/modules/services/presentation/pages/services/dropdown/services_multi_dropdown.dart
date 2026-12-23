import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/enum/user_type.dart';
import 'package:taxzilla_app/modules/services/domain/entities/service.dart';
import 'package:taxzilla_app/modules/services/presentation/controllers/services_dropdown_controller.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/multi_select_labeled_dropdown.dart';

class ServicesMultiDropdown extends GetView<ServicesDropdownController> {
  final String labelName;
  final String hint;
  final TextFieldState dropdownState;
  final List<Service>? selectedValues;
  final Function(Service?) onSelected;
  final bool isRequired;
  final bool enabled;
  final bool showLabelName;
  final String? vertical;

  const ServicesMultiDropdown({
    super.key,
    required this.labelName,
    required this.hint,
    required this.dropdownState,
    required this.onSelected,
    this.selectedValues,
    this.isRequired = false,
    this.showLabelName = true,
    this.enabled = true,
    this.vertical,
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
        showProfile: true,
        isLoading: controller.isFetchingServices.value,
        selectedValues: selectedValues
            ?.map((e) => LabeledDropdownValue(id: e.id, name: e.name))
            .toList(),
        enableFilter: true,
        userType: UserType.employee,
        items: controller.services
            .map((e) => LabeledDropdownValue(id: e.id, name: e.name))
            .toList(),
        onSelected: (id) async =>
            onSelected(await controller.getServiceFromId(id)),
        onChanged: (val) =>
            controller.onChangeServiceDropdown(val, vertical: vertical),
      ),
    );
  }
}
