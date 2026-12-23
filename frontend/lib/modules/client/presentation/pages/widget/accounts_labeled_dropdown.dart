import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/presentation/controller/accounts_dropdown_controller.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/branch.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/designation.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/custom_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:uicons/uicons.dart';

class AccountsLabeledDropdown extends GetView<AccountsDropdownController> {
  final String labelName;
  final String hint;
  final TextStyle? hintStyle;
  final String? valueName;
  final TextFieldState dropdownState;
  final FilterUserData? selectedValue;
  final Function(FilterUserData?) onSelected;
  final Function()? onClear;
  final Function()? onAddAccount;
  final bool isRequired;
  final bool enabled;
  final bool showLabelName;
  final bool enableFilter;
  final bool? showTrailingIcon;
  final Designation? designation;
  final Branch? branch;
  final String? agentId;
  final Color? inputDecorationThemeColor;

  const AccountsLabeledDropdown({
    super.key,
    required this.labelName,
    required this.hint,
    required this.dropdownState,
    required this.onSelected,
    this.agentId,
    this.branch,
    this.hintStyle,
    this.inputDecorationThemeColor,
    this.showTrailingIcon,
    this.valueName,
    this.designation,
    this.onClear,
    this.selectedValue,
    this.isRequired = false,
    this.showLabelName = true,
    this.enableFilter = false,
    this.enabled = true,
    this.onAddAccount,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: controller.getAccountFromId(selectedValue?.id),
      builder: (context, snapshot) {
        return Obx(
          () {
            FilterUserData? selectedAccount = snapshot.data;
            bool isFetching = controller.isFetchingAccounts.value ||
                snapshot.connectionState == ConnectionState.waiting;

            return LabeledDropdown(
              hint: hint,
              labelName: labelName,
              hintStyle: hintStyle,
              showLabelName: showLabelName,
              isRequired: isRequired,
              enableFilter: enableFilter,
              enabled: enabled,
              dropDownState: dropdownState,
              showProfile: true,
              inputDecorationThemeColor: inputDecorationThemeColor,
              onClear: onClear,
              isLoading: isFetching,
              selectedValue: selectedAccount?.toLabeledDropdownValue(),
              onChanged: (id) =>
                  controller.onChangeAccountDropdown(id, agent: agentId),
              onSelected: (id) async =>
                  onSelected(await controller.getAccountFromId(id)),
              items: controller.accounts
                  .map((e) => e.toLabeledDropdownValue())
                  .toList(),
              showTrailingIcon:
                  onClear != null && !isFetching && selectedAccount != null,
              onAddButtonClicked: onAddAccount,
              addButton: onAddAccount == null
                  ? null
                  : CustomDropdownMenuEntry(
                      value: '',
                      label: 'Add Client',
                      leadingIcon: Icon(UIcons.regularRounded.add),
                    ),
            );
          },
        );
      },
    );
  }
}
