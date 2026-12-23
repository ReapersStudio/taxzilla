import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';

class LabeledTextField extends StatelessWidget {
  final String fieldHintText;
  final String? labelName;
  final TextFieldState textFieldState;

  final List<String>? autofillHints;
  final bool? autoFocus;

  final bool enabled;
  final TextInputType? keyboardType;
  final String? helperText;

  final int? maxLength;
  final bool obscureText;
  final bool readOnly;
  final Widget? prefixIcon;
  final bool showLabelName;
  final Widget? suffixIcon;

  final void Function(String)? onChanged;
  final void Function(String)? onFieldSubmitted;
  final void Function()? onTap;
  final List<TextInputFormatter>? inputFormatters;
  final TextCapitalization textCapitalization;
  final TextInputAction? textInputAction;
  final bool isRequired;
  final int? maxLines;
  final int? minLines;

  const LabeledTextField({
    super.key,
    required this.fieldHintText,
    required this.textFieldState,
    this.labelName,
    this.helperText,
    this.autofillHints,
    this.autoFocus,
    this.showLabelName = true,
    this.enabled = true,
    this.inputFormatters,
    this.keyboardType,
    this.maxLength,
    this.obscureText = false,
    this.onChanged,
    this.onFieldSubmitted,
    this.onTap,
    this.readOnly = false,
    this.prefixIcon,
    this.suffixIcon,
    this.textCapitalization = TextCapitalization.none,
    this.textInputAction,
    this.isRequired = false,
    this.minLines,
    this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Get.theme;
    final int? effectiveMaxLines = obscureText ? 1 : maxLines;
    final int? effectiveMinLines = obscureText ? 1 : minLines;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (showLabelName) ...[
          RichText(
            text: TextSpan(
              text: labelName,
              style: theme.textTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.w400,
              ),
              children: [
                TextSpan(
                  text: isRequired ? TrConstants.star.tr : '',
                  style: theme.textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w400,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
          ),
          6.vspace,
        ],
        TextFormField(
          autofillHints: autofillHints,
          autofocus: autoFocus ?? false,
          controller: textFieldState.controller,
          enabled: enabled,
          focusNode: textFieldState.focusNode,
          decoration: InputDecoration(
            helperText: helperText,
            hintText: fieldHintText,
            errorText: textFieldState.errorText,
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            helperStyle: Get.theme.textTheme.labelSmall,
          ),
          inputFormatters: inputFormatters,
          keyboardType: keyboardType,
          maxLength: maxLength,
          maxLines: effectiveMaxLines,
          minLines: effectiveMinLines,
          obscuringCharacter: TrConstants.star.tr,
          obscureText: obscureText,
          onChanged: onChanged,
          onFieldSubmitted: onFieldSubmitted,
          onTap: onTap,
          readOnly: readOnly,
          style: Get.textTheme.bodyMedium?.copyWith(
            color: !enabled ? Get.theme.disabledColor : null,
            fontWeight: FontWeight.w500,
          ),
          textCapitalization: textCapitalization,
          textInputAction: textInputAction,
        ),
      ],
    );
  }
}
