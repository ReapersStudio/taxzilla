import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/branch.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/designation.dart';
import 'package:taxzilla_app/shared/presentation/controller/users_dropdown_controller.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/custom_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:uicons/uicons.dart';

class UsersLabeledDropdown extends GetView<UsersDropdownController> {
  final String labelName;
  final String hint;
  final TextFieldState dropdownState;
  final FilterUserData? selectedValue;
  final Function(FilterUserData?) onSelected;
  final Function()? onClear;
  final Function()? onAddUser;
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

  const UsersLabeledDropdown({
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
    this.hintStyle,
    this.inputDecorationThemeColor,
    this.showTrailingIcon,
    this.valueName,
    this.onAddUser,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: controller.getUserFromId(selectedValue?.id),
      builder: (context, snapshot) {
        return Obx(
          () {
            FilterUserData? selectedUser = snapshot.data;
            bool isFetching = controller.isFetchingUsers.value ||
                snapshot.connectionState == ConnectionState.waiting;

            return LabeledDropdown(
              hint: hint,
              hintStyle: hintStyle,
              labelName: labelName,
              showLabelName: showLabelName,
              isRequired: isRequired,
              enabled: enabled,
              enableFilter: enableFilter,
              inputDecorationThemeColor: inputDecorationThemeColor,
              dropDownState: dropdownState,
              showProfile: true,
              onClear: onClear,
              isLoading: isFetching,
              selectedValue: selectedUser?.toLabeledDropdownValue(),
              showInfo: true,
              showTrailingIcon:
                  showTrailingIcon ?? !isFetching && selectedUser != null,
              onChanged: controller.onChangeUserDropdown,
              items: controller.users
                  .map((e) => e.toLabeledDropdownValue())
                  .toList(),
              onSelected: (id) async =>
                  onSelected(await controller.getUserFromId(id)),
              onAddButtonClicked: onAddUser,
              addButton: onAddUser == null
                  ? null
                  : CustomDropdownMenuEntry(
                      value: '',
                      label: 'Add User',
                      leadingIcon: Icon(UIcons.regularRounded.add),
                    ),
            );
          },
        );
      },
    );
  }
}
