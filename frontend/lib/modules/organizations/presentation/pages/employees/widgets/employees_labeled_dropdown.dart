import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/branch.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/designation.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/employees_dropdown_controller.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/domain/resources/enum/user_role.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/custom_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:uicons/uicons.dart';

class EmployeesLabeledDropdown extends StatefulWidget {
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
  final List<UserRole>? roles;

  const EmployeesLabeledDropdown({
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
    this.inputDecorationThemeColor,
    this.roles,
  });

  @override
  State<EmployeesLabeledDropdown> createState() =>
      _EmployeesLabeledDropdownState();
}

class _EmployeesLabeledDropdownState extends State<EmployeesLabeledDropdown> {
  final EmployeesDropdownController controller = Get.find();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.getEmployeesWithRoles(widget.roles);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isInitializing.value
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : FutureBuilder<FilterUserData?>(
              future: controller.getEmployeeFromId(widget.selectedValue?.id),
              builder: (context, snapshot) {
                List<FilterUserData> employees =
                    controller.employeesData(widget.roles);

                FilterUserData? selectedEmployee = snapshot.data;
                bool isFetching =
                    snapshot.connectionState == ConnectionState.waiting;

                return LabeledDropdown(
                  hint: widget.hint,
                  hintStyle: widget.hintStyle,
                  labelName: widget.labelName,
                  showLabelName: widget.showLabelName,
                  isRequired: widget.isRequired,
                  enableFilter: widget.enableFilter,
                  enabled: widget.enabled,
                  dropDownState: widget.dropdownState,
                  inputDecorationThemeColor: widget.inputDecorationThemeColor,
                  onClear: widget.onClear,
                  showProfile: true,
                  isLoading: isFetching,
                  selectedValue: selectedEmployee?.toLabeledDropdownValue(),
                  showTrailingIcon: widget.showTrailingIcon ??
                      (!isFetching &&
                          selectedEmployee != null &&
                          widget.onClear != null),
                  onChanged: (val) =>
                      controller.onChangeEmployeeDropdown(val, widget.roles),
                  items:
                      employees.map((e) => e.toLabeledDropdownValue()).toList(),
                  onSelected: (id) async =>
                      widget.onSelected(await controller.getEmployeeFromId(id)),
                  onAddButtonClicked: widget.onAddEmployee,
                  addButton: widget.onAddEmployee == null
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
