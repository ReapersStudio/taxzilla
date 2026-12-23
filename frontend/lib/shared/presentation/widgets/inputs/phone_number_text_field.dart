import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/countries_dropdown_controller.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_const.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';

class PhoneNumberTextField extends GetView<CountriesDropdownController> {
  final List<String>? autofillHints;
  final TextFieldState mobileNumberState;
  final TextFieldState countryCodeState;
  final void Function(String)? onChanged;
  final void Function(String?)? onSelected;
  final void Function(String)? onFieldSubmitted;
  final TextInputAction? textInputAction;
  final bool readOnly;
  final bool enabled;
  final String? initialSelection;
  final bool isRequired;
  final String? hintText;

  const PhoneNumberTextField({
    super.key,
    required this.mobileNumberState,
    this.autofillHints,
    this.onChanged,
    required this.countryCodeState,
    this.onSelected,
    this.readOnly = false,
    this.enabled = true,
    this.textInputAction,
    this.initialSelection,
    this.onFieldSubmitted,
    this.hintText,
    this.isRequired = false,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RichText(
            text: TextSpan(
              text: TrConstants.phoneNumber.tr,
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
          8.vspace,
          Container(
            clipBehavior: Clip.hardEdge,
            decoration: BoxDecoration(
              borderRadius: 12.circularBorderRadius,
              border: Border.all(
                width: countryCodeState.errorText.isNotEmpty ||
                        mobileNumberState.errorText.isNotEmpty
                    ? 1
                    : 0,
                color: countryCodeState.errorText.isNotEmpty ||
                        mobileNumberState.errorText.isNotEmpty
                    ? Colors.red
                    : Colors.transparent,
              ),
            ),
            child: Row(
              children: [
                controller.isFetchingCountries.value
                    ? const SizedBox()
                    : DropdownMenu(
                        width: 96,
                        controller: countryCodeState.controller,
                        dropdownMenuEntries: controller.countries
                            .map(
                              (item) => DropdownMenuEntry(
                                label: '+${item.code.toString()}',
                                value: item.code.toString(),
                              ),
                            )
                            .toList(),
                        enabled: enabled,
                        enableSearch: true,
                        initialSelection: initialSelection,
                        inputDecorationTheme: InputDecorationTheme(
                          contentPadding: 8.allPadding,
                          focusedBorder: InputBorder.none,
                          activeIndicatorBorder: BorderSide.none,
                          enabledBorder: InputBorder.none,
                          disabledBorder: InputBorder.none,
                          border: InputBorder.none,
                          filled: true,
                          fillColor: context.isDarkMode
                              ? AppColors.darkFillColor
                              : AppColors.lightFillColor,
                        ),
                        onSelected: onSelected,
                        requestFocusOnTap: true,
                        textStyle: Get.textTheme.bodyMedium?.copyWith(
                          color: !enabled ? Get.theme.disabledColor : null,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                Expanded(
                  child: TextField(
                    autofillHints: autofillHints,
                    controller: mobileNumberState.controller,
                    decoration: InputDecoration(
                      focusedBorder: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      disabledBorder: InputBorder.none,
                      border: InputBorder.none,
                      hintText: hintText ?? 'Phone Number',
                      counterText: '',
                    ),
                    enabled: enabled,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    keyboardType: TextInputType.phone,
                    maxLength: AppConstants.maxPhoneNumberLength,
                    onChanged: onChanged,
                    onSubmitted: onFieldSubmitted,
                    readOnly: readOnly,
                    style: Get.textTheme.bodyMedium?.copyWith(
                      color: !enabled ? Get.theme.disabledColor : null,
                      fontWeight: FontWeight.w500,
                    ),
                    textInputAction: textInputAction,
                  ),
                ),
              ],
            ),
          ),
          4.vspace,
          mobileNumberState.errorText.isNotEmpty
              ? Text(
                  mobileNumberState.errorText!,
                  style: Get.textTheme.labelSmall!.copyWith(
                    color: Colors.red,
                  ),
                )
              : const SizedBox(),
          countryCodeState.errorText.isNotEmpty
              ? Text(
                  countryCodeState.errorText!,
                  style: Get.textTheme.labelMedium!.copyWith(
                    color: Colors.red,
                  ),
                )
              : const SizedBox(),
        ],
      ),
    );
  }
}
