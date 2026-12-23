import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/external/presentation/controllers/agents_dropdown_controller.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/branch.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/designation.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/custom_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:uicons/uicons.dart';

class AgentsLabeledDropdown extends GetView<AgentsDropdownController> {
  final String labelName;
  final String hint;
  final TextFieldState dropdownState;
  final FilterUserData? selectedValue;
  final Function(FilterUserData?) onSelected;
  final Function()? onClear;
  final Function()? onAddAgent;
  final bool isRequired;
  final bool enabled;
  final bool showLabelName;
  final Designation? designation;
  final Branch? branch;
  final bool enableFilter;
  final bool? showTrailingIcon;
  final TextStyle? hintStyle;
  final Color? inputDecorationThemeColor;
  final String? valueName;

  const AgentsLabeledDropdown({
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
    this.enableFilter = false,
    this.onAddAgent,
    this.hintStyle,
    this.inputDecorationThemeColor,
    this.showTrailingIcon,
    this.valueName,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: controller.getAgentFromId(selectedValue?.id),
      builder: (context, snapshot) {
        return Obx(
          () {
            FilterUserData? selectedAgent = snapshot.data;
            bool isFetching =
                snapshot.connectionState == ConnectionState.waiting;

            return LabeledDropdown(
              hint: hint,
              hintStyle: hintStyle,
              labelName: labelName,
              showLabelName: showLabelName,
              isRequired: isRequired,
              enabled: enabled,
              enableFilter: enableFilter,
              dropDownState: dropdownState,
              inputDecorationThemeColor: inputDecorationThemeColor,
              showProfile: true,
              onClear: onClear,
              isLoading: isFetching,
              selectedValue: selectedAgent?.toLabeledDropdownValue(),
              onChanged: (val) => controller.onChangeAgentDropdown(val),
              onSelected: (id) async =>
                  onSelected(await controller.getAgentFromId(id)),
              items: controller.agents
                  .map((e) => e.toLabeledDropdownValue())
                  .toList(),
              showTrailingIcon: showTrailingIcon ??
                  onClear != null && !isFetching && selectedAgent != null,
              onAddButtonClicked: onAddAgent,
              addButton: onAddAgent == null
                  ? null
                  : CustomDropdownMenuEntry(
                      value: '',
                      label: 'Add Agent',
                      leadingIcon: Icon(UIcons.regularRounded.add),
                    ),
            );
          },
        );
      },
    );
  }
}
