import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/enum/user_type.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/custom_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/profile_picture.dart';
import 'package:uicons/uicons.dart';

class LabeledDropdown extends StatelessWidget {
  final String hint;
  final TextStyle? hintStyle;
  final String? labelName;
  final IconData? endIcon;
  final List<LabeledDropdownValue> items;
  final LabeledDropdownValue? selectedValue;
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
  final bool showLabelName;
  final CustomDropdownMenuEntry<String>? addButton;
  final bool showProfile;
  final bool showInfo;
  final bool isLoading;
  final bool showTrailingIcon;
  final Color? inputDecorationThemeColor;

  const LabeledDropdown({
    super.key,
    this.labelName,
    required this.hint,
    required this.items,
    required this.dropDownState,
    this.hintStyle,
    this.selectedValue,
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
    this.inputDecorationThemeColor,
    this.showInfo = false,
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
        CustomDropdown(
          menuHeight: 250,
          enabled: enabled,
          controller: dropDownState.controller,
          expandedInsets: const EdgeInsets.all(0),
          onChanged: onChanged,
          onSelected: onSelected,
          hintText: hint,
          hintStyle: hintStyle,
          enableSearch: enableSearch,
          enableFilter: enableFilter,
          requestFocusOnTap: requestFocusOnTap,
          focusNode: dropDownState.focusNode,
          inputDecorationTheme: InputDecorationThemeData(
            filled: true,
            fillColor: inputDecorationThemeColor ??
                (Get.isDarkMode
                    ? AppColors.darkFillColor
                    : AppColors.lightFillColor),
          ),
          textStyle: Get.textTheme.bodyMedium?.copyWith(
            color: !enabled ? Get.theme.disabledColor : null,
            fontWeight: FontWeight.w500,
          ),
          errorText: dropDownState.errorText,
          leadingIcon: showProfile && selectedValue != null
              ? ProfilePicture.small(
                  image: selectedValue?.profile,
                  icon: selectedValue?.icon,
                  userType: selectedValue?.userType ?? UserType.employee,
                )
              : null,
          trailingIcon: isLoading
              ? const SizedBox(
                  height: 16,
                  width: 16,
                  child: CircularProgressIndicator(),
                )
              : showTrailingIcon
                  ? Icon(UIcons.regularRounded.cross, size: 16)
                  : null,
          onTapTrailingIcon: onClear,
          initialSelection: selectedValue?.id,
          addButton: addButton,
          onAddButtonClicked: onAddButtonClicked,
          dropdownMenuEntries: items.map(
            (item) {
              return CustomDropdownMenuEntry(
                value: item.id,
                label: item.name ?? '',
                labelWidget: Row(
                  children: [
                    if (showProfile) ...[
                      ProfilePicture.small(
                        image: item.profile,
                        icon: item.icon,
                        userType: item.userType ?? UserType.employee,
                      ),
                      8.hspace,
                    ],
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.name ?? '',
                            overflow: TextOverflow.ellipsis,
                          ),
                          if (showInfo && item.info != null) ...[
                            4.vspace,
                            Text(
                              '${item.info!} ${item.userType != null ? '|| ${item.userType!.name}' : ''}',
                              style: Get.textTheme.bodySmall,
                            ),
                          ]
                        ],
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
    );
  }
}
