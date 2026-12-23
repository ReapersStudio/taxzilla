import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/enum/user_type.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/theme_colors_extension.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/custom_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/profile_picture.dart';

class MultiSelectLabeledDropdown extends StatelessWidget {
  final String hint;
  final String? labelName;
  final IconData? endIcon;
  final List<LabeledDropdownValue> items;
  final List<LabeledDropdownValue>? selectedValues;
  final TextFieldState dropDownState;
  final void Function(String?)? onSelected;
  final void Function(String?)? onChanged;
  final bool enabled;
  final bool enableSearch;
  final bool enableFilter;
  final bool isRequired;
  final bool? requestFocusOnTap;
  final void Function()? endIconOnPressed;
  final void Function()? onAddButtonClicked;
  final void Function()? onClear;
  final bool? showLabelName;
  final CustomDropdownMenuEntry<String>? addButton;
  final UserType userType;
  final bool showProfile;
  final bool isLoading;
  final bool showTrailingIcon;

  const MultiSelectLabeledDropdown({
    super.key,
    this.labelName,
    required this.hint,
    required this.items,
    required this.dropDownState,
    this.selectedValues,
    this.onSelected,
    this.onChanged,
    this.enabled = true,
    this.enableSearch = true,
    this.enableFilter = false,
    this.isRequired = false,
    this.endIcon,
    this.endIconOnPressed,
    this.requestFocusOnTap = true,
    this.showLabelName = true,
    this.addButton,
    this.onAddButtonClicked,
    this.onClear,
    this.userType = UserType.employee,
    this.showProfile = false,
    this.isLoading = false,
    this.showTrailingIcon = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showLabelName == true) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              RichText(
                text: TextSpan(
                  text: labelName ?? hint,
                  style: Get.textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w400,
                  ),
                  children: [
                    TextSpan(
                      text: isRequired ? TrConstants.star.tr : '',
                      style: Get.textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w400,
                        color: Colors.red,
                      ),
                    ),
                  ],
                ),
              ),
              if (endIcon != null)
                InkWell(
                  onTap: endIconOnPressed,
                  borderRadius: AppSizes.borderRadius.circularBorderRadius,
                  child: Padding(
                    padding: 8.horizontalPadding,
                    child: Icon(
                      endIcon,
                      size: 16,
                    ),
                  ),
                ),
            ],
          ),
          6.vspace,
        ],
        Container(
          decoration: BoxDecoration(
            borderRadius: 16.circularBorderRadius,
            color: Get.theme.extension<AppThemeColors>()!.otpPinFillColor,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
          child: Wrap(
            spacing: 8.0,
            runSpacing: 8.0,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              if (selectedValues.isNotNullOrEmpty())
                ...selectedValues!.map((chip) {
                  return Chip(
                    avatar: !showProfile
                        ? null
                        : ProfilePicture.small(
                            image: chip.profile,
                            userType: userType,
                          ),
                    label: Text(chip.name ?? ''),
                    deleteIcon: const Icon(Icons.cancel),
                    onDeleted:
                        onSelected == null ? null : () => onSelected!(chip.id),
                  );
                }),
              CustomDropdown(
                menuHeight: 250,
                enabled: enabled,
                controller: dropDownState.controller,
                expandedInsets: const EdgeInsets.all(0),
                onChanged: onChanged,
                onSelected: onSelected,
                hintText: hint,
                enableSearch: enableSearch,
                enableFilter: enableFilter,
                requestFocusOnTap: requestFocusOnTap,
                isMultiselect: true,
                inputDecorationTheme: InputDecorationThemeData(
                  filled: true,
                  //TODO : use theme extension
                  fillColor: context.isDarkMode
                      ? AppColors.darkFillColor
                      : AppColors.lightFillColor,
                ),
                textStyle: Get.textTheme.bodyMedium?.copyWith(
                  color: !enabled ? Get.theme.disabledColor : null,
                  fontWeight: FontWeight.w500,
                ),
                errorText: dropDownState.errorText,
                trailingIcon: isLoading
                    ? const SizedBox(
                        height: 16,
                        width: 16,
                        child: CircularProgressIndicator(),
                      )
                    : null,
                onTapTrailingIcon: onClear,
                addButton: addButton,
                onAddButtonClicked: onAddButtonClicked,
                dropdownMenuEntries: items.map(
                  (item) {
                    return CustomDropdownMenuEntry(
                      value: item.id,
                      label: item.name ?? '',
                      labelWidget: Row(
                        children: [
                          Checkbox(
                            value: selectedValues?.any((e) => e.id == item.id),
                            onChanged: onSelected == null
                                ? null
                                : (val) => onSelected!(item.id),
                          ),
                          if (showProfile) ...[
                            8.hspace,
                            ProfilePicture.small(
                              image: item.profile,
                              icon: item.icon,
                              userType: userType,
                              radius: 12,
                            ),
                            8.hspace,
                          ],
                          Expanded(
                            child: Text(
                              item.name ?? '',
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (item.iconData != null) ...[
                            Padding(
                              padding: 8.horizontalPadding,
                              child: Icon(
                                item.iconData,
                                size: 16,
                              ),
                            ),
                          ]
                        ],
                      ),
                    );
                  },
                ).toList(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
