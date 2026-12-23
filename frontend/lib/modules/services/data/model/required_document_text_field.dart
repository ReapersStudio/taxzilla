import 'package:flutter_kit/util/types/text_field_state.dart';

class RequiredDocumentTextField {
  final TextFieldState nameState;
  final TextFieldState descriptionState;

  RequiredDocumentTextField({
    required this.nameState,
    required this.descriptionState,
  });
}
