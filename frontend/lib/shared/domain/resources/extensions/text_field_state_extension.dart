import 'package:flutter_kit/util/types/text_field_state.dart';

extension TextFieldStateExtension on TextFieldState {
  String get text => controller.text;

  String get trimmed => controller.text.trim();

  bool get isValid => text.isNotEmpty;

  void clear() {
    errorText = null;
    controller.clear();
    focusNode.unfocus();
  }

  void error(String error) => errorText = error;
  void clearError() => errorText = null;

  void unFocus() => focusNode.unfocus();
  void focus() => focusNode.requestFocus();
}
