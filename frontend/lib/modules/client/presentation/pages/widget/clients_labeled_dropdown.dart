import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/presentation/controller/clients_dropdown_controller.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/branch.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/designation.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/custom_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:uicons/uicons.dart';

class ClientsLabeledDropdown extends GetView<ClientsDropdownController> {
  final String labelName;
  final String hint;
  final TextFieldState dropdownState;
  final FilterUserData? selectedValue;
  final Function(FilterUserData?) onSelected;
  final Function()? onClear;
  final Function()? onAddClient;
  final bool isRequired;
  final bool enabled;
  final bool showLabelName;
  final Designation? designation;
  final Branch? branch;

  const ClientsLabeledDropdown({
    super.key,
    required this.labelName,
    required this.hint,
    required this.dropdownState,
    required this.onSelected,
    this.branch,
    this.designation,
    this.onClear,
    this.selectedValue,
    this.isRequired = false,
    this.showLabelName = true,
    this.enabled = true,
    this.onAddClient,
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
        showProfile: true,
        onClear: onClear,
        isLoading: controller.isFetchingClients.value,
        selectedValue: selectedValue?.toLabeledDropdownValue(),
        onChanged: controller.onChangeClientDropdown,
        onSelected: (id) => onSelected(controller.getClientFromId(id)),
        items:
            controller.clients.map((e) => e.toLabeledDropdownValue()).toList(),
        showTrailingIcon: onClear != null &&
            !controller.isFetchingClients.value &&
            selectedValue != null,
        onAddButtonClicked: onAddClient,
        addButton: onAddClient == null
            ? null
            : CustomDropdownMenuEntry(
                value: '',
                label: 'Add Client',
                leadingIcon: Icon(UIcons.regularRounded.add),
              ),
      ),
    );
  }
}
