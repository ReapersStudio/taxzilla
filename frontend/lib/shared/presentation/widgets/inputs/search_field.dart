import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';

class SearchField extends StatelessWidget {
  final String? fieldHintText;
  final String? labelName;
  final TextFieldState textFieldState;
  final List<String>? autofillHints;
  final bool enabled;
  final TextInputType? keyboardType;
  final int? maxLength;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final void Function(String)? onChanged;
  final void Function(String)? onFieldSubmitted;
  final void Function()? onTap;
  final List<TextInputFormatter>? inputFormatters;
  final TextCapitalization textCapitalization;
  final int? maxLines;
  final int? minLines;

  const SearchField({
    super.key,
    this.labelName,
    this.fieldHintText,
    required this.textFieldState,
    this.autofillHints,
    this.enabled = true,
    this.inputFormatters,
    this.keyboardType,
    this.maxLength,
    this.onChanged,
    this.onFieldSubmitted,
    this.onTap,
    this.prefixIcon,
    this.suffixIcon,
    this.textCapitalization = TextCapitalization.none,
    this.minLines,
    this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autofillHints: autofillHints,
      controller: textFieldState.controller,
      enabled: enabled,
      decoration: InputDecoration(
        hintText: fieldHintText ?? TrConstants.searchByName.tr,
        errorText: textFieldState.errorText,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
      ),
      inputFormatters: inputFormatters,
      keyboardType: keyboardType ?? TextInputType.name,
      maxLength: maxLength,
      maxLines: maxLines,
      minLines: minLines,
      onChanged: onChanged,
      onFieldSubmitted: onFieldSubmitted,
      onTap: onTap,
      style: Get.textTheme.bodyMedium?.copyWith(
        color: !enabled ? Get.theme.disabledColor : null,
        fontWeight: FontWeight.w500,
      ),
      textCapitalization: textCapitalization,
      textInputAction: TextInputAction.search,
    );
  }
}
