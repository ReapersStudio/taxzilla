import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/enum/user_type.dart';
import 'package:taxzilla_app/shared/presentation/controller/users_dropdown_controller.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/multi_select_labeled_dropdown.dart';

class UsersMultiDropdown extends GetView<UsersDropdownController> {
  final String labelName;
  final String hint;
  final TextFieldState dropdownState;
  final List<FilterUserData>? selectedValues;
  final Function(FilterUserData?) onSelected;
  final bool isRequired;
  final bool enabled;
  final bool showLabelName;

  const UsersMultiDropdown({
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
        showProfile: true,
        isLoading: controller.isFetchingUsers.value,
        selectedValues:
            selectedValues?.map((e) => e.toLabeledDropdownValue()).toList(),
        enableFilter: true,
        userType: UserType.employee,
        items: controller.users.map((e) => e.toLabeledDropdownValue()).toList(),
        onSelected: (id) async =>
            onSelected(await controller.getUserFromId(id)),
        onChanged: controller.onChangeUserDropdown,
      ),
    );
  }
}
