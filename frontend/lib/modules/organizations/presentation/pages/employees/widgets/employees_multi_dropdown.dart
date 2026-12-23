import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/enum/user_type.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/employees_dropdown_controller.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/domain/resources/enum/user_role.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/multi_select_labeled_dropdown.dart';

class EmployeesMultiDropdown extends StatefulWidget {
  final String labelName;
  final String hint;
  final TextFieldState dropdownState;
  final List<FilterUserData>? selectedValues;
  final Function(FilterUserData?) onSelected;
  final bool isRequired;
  final bool enabled;
  final bool showLabelName;
  final List<UserRole>? roles;
  final int? hash;

  const EmployeesMultiDropdown({
    super.key,
    required this.labelName,
    required this.hint,
    required this.dropdownState,
    required this.onSelected,
    this.selectedValues,
    this.isRequired = false,
    this.showLabelName = true,
    this.enabled = true,
    this.roles,
    this.hash,
  });

  @override
  State<EmployeesMultiDropdown> createState() => _EmployeesMultiDropdownState();
}

class _EmployeesMultiDropdownState extends State<EmployeesMultiDropdown> {
  final EmployeesDropdownController controller = Get.find();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.getEmployees(roles: widget.roles);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        List<FilterUserData> employees = controller.employeesData(widget.roles);

        return MultiSelectLabeledDropdown(
          hint: widget.hint,
          labelName: widget.labelName,
          showLabelName: widget.showLabelName,
          isRequired: widget.isRequired,
          enabled: widget.enabled,
          dropDownState: widget.dropdownState,
          showProfile: true,
          isLoading: controller.isFetchingEmployees.value,
          selectedValues: widget.selectedValues
              ?.map((e) => e.toLabeledDropdownValue())
              .toList(),
          enableFilter: true,
          userType: UserType.employee,
          items: employees.map((e) => e.toLabeledDropdownValue()).toList(),
          onSelected: (id) async =>
              widget.onSelected(await controller.getEmployeeFromId(id)),
          onChanged: (val) =>
              controller.onChangeEmployeeDropdown(val, widget.roles),
        );
      },
    );
  }
}
