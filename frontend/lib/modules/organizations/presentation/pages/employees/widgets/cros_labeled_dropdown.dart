import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/branch.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/designation.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/cros_dropdown_controller.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/custom_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:uicons/uicons.dart';

class CrosLabeledDropdown extends GetView<CrosDropdownController> {
  final String labelName;
  final String hint;
  final TextStyle? hintStyle;
  final TextFieldState dropdownState;
  final FilterUserData? selectedValue;
  final String? valueName;
  final Function(FilterUserData?) onSelected;
  final Function()? onClear;
  final Function()? onAddEmployee;
  final bool isRequired;
  final bool enabled;
  final bool enableFilter;
  final bool showLabelName;
  final bool? showTrailingIcon;
  final Designation? designation;
  final Branch? branch;
  final Color? inputDecorationThemeColor;
  final bool isMigration;

  const CrosLabeledDropdown({
    super.key,
    required this.labelName,
    required this.hint,
    required this.dropdownState,
    required this.onSelected,
    this.branch,
    this.valueName,
    this.onAddEmployee,
    this.hintStyle,
    this.showTrailingIcon,
    this.designation,
    this.onClear,
    this.selectedValue,
    this.isRequired = false,
    this.showLabelName = true,
    this.enabled = true,
    this.enableFilter = false,
    this.isMigration = false,
    this.inputDecorationThemeColor,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isInitializing.value
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : FutureBuilder<FilterUserData?>(
              future: isMigration
                  ? controller.getCroFromName(valueName)
                  : controller.getEmployeeFromId(selectedValue?.id),
              builder: (context, snapshot) {
                FilterUserData? selectedEmployee = snapshot.data;
                bool isFetching =
                    snapshot.connectionState == ConnectionState.waiting;

                return LabeledDropdown(
                  hint: hint,
                  hintStyle: hintStyle,
                  labelName: labelName,
                  showLabelName: showLabelName,
                  isRequired: isRequired,
                  enableFilter: enableFilter,
                  enabled: enabled,
                  dropDownState: dropdownState,
                  inputDecorationThemeColor: inputDecorationThemeColor,
                  onClear: onClear,
                  showProfile: true,
                  isLoading: isFetching,
                  selectedValue: selectedEmployee?.toLabeledDropdownValue(),
                  showTrailingIcon: showTrailingIcon ??
                      (!isFetching &&
                          selectedEmployee != null &&
                          onClear != null),
                  onChanged: (val) => controller.onChangeEmployeeDropdown(val),
                  items: controller.cros
                      .map((e) => e.toLabeledDropdownValue())
                      .toList(),
                  onSelected: (id) async =>
                      onSelected(await controller.getEmployeeFromId(id)),
                  onAddButtonClicked: onAddEmployee,
                  addButton: onAddEmployee == null
                      ? null
                      : CustomDropdownMenuEntry(
                          value: '',
                          label: 'Add Employee',
                          leadingIcon: Icon(UIcons.regularRounded.add),
                        ),
                );
              },
            ),
    );
  }
}
