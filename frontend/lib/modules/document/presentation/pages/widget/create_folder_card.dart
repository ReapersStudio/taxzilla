import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';

class CreateFolderCard extends StatelessWidget {
  final TextFieldState nameState;
  final TextFieldState descriptionState;
  final bool isUpdate;

  const CreateFolderCard({
    super.key,
    required this.nameState,
    required this.descriptionState,
    required this.isUpdate,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        LabeledTextField(
          labelName: TrConstants.name.tr,
          keyboardType: TextInputType.name,
          fieldHintText: TrConstants.name.tr,
          textFieldState: nameState,
          textCapitalization: TextCapitalization.words,
          textInputAction: TextInputAction.next,
        ),
        16.vspace,
        if (isUpdate) ...[
          LabeledTextField(
            labelName: TrConstants.description.tr,
            keyboardType: TextInputType.name,
            fieldHintText: TrConstants.description.tr,
            textFieldState: descriptionState,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
          ),
          16.vspace
        ],
      ],
    );
  }
}
