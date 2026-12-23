import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/document/domain/resources/file_type.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:taxzilla_app/shared/presentation/widgets/file_picker.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';

class CreateFileCard extends StatelessWidget {
  final int? limit;
  final TextFieldState nameState;
  final TextFieldState descriptionState;
  final TextFieldState? fileState;
  final Function({PlatformFile? file, String? errorMessage}) onSelectFile;
  final bool isUpdate;

  const CreateFileCard({
    super.key,
    required this.nameState,
    required this.descriptionState,
    required this.isUpdate,
    required this.onSelectFile,
    this.fileState,
    this.limit,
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
            keyboardType: TextInputType.text,
            fieldHintText: TrConstants.description.tr,
            textFieldState: descriptionState,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.done,
          ),
          16.vspace,
        ],
        if (!isUpdate) ...[
          FilePickerTextField(
            textFieldState: fileState!,
            onComplete: onSelectFile,
            extensions: CustomFileType.values.map((e) => e.id).toList(),
          ),
          16.vspace,
        ],
      ],
    );
  }
}
