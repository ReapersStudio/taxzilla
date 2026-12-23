import 'package:get/get.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';

extension ErrorTextExtension on Rx<TextFieldState> {
  void clearError() {
    update((state) => state?.errorText = null);
  }

  void error(String? errorText) {
    update((state) => state?.errorText = errorText ?? '');
  }

  void clear() {
    update((state) {
      state?.errorText = null;
      state?.controller.clear();
    });
  }
}

extension TextFieldExtension on Rx<TextFieldState> {
  String get trimmed => value.controller.text.trim();

  String get text => value.controller.text;

  void trim() => value.controller.text = value.controller.text.trim();
}
