import 'dart:developer';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:uicons/uicons.dart';

class FilePickerTextField extends StatefulWidget {
  final bool isEnabled;
  final bool allowMultiple;
  final TextFieldState textFieldState;
  final int? limit;
  final List<String>? extensions;
  final String? helperText;
  final Function({PlatformFile? file, String? errorMessage}) onComplete;

  const FilePickerTextField({
    super.key,
    this.isEnabled = true,
    this.allowMultiple = false,
    required this.textFieldState,
    required this.onComplete,
    this.helperText,
    this.limit,
    this.extensions,
  });

  @override
  State<FilePickerTextField> createState() => _FilePickerTextFieldState();
}

class _FilePickerTextFieldState extends State<FilePickerTextField> {
  @override
  Widget build(BuildContext context) {
    return LabeledTextField(
      labelName: 'Select Document',
      fieldHintText: 'Select Document',
      readOnly: true,
      enabled: widget.isEnabled,
      helperText: widget.helperText,
      prefixIcon: Icon(
        UIcons.regularRounded.upload,
        size: 16,
      ),
      textFieldState: widget.textFieldState,
      onTap: () async {
        try {
          await FilePicker.platform
              .pickFiles(
            allowMultiple: widget.allowMultiple,
            withData: true,
            type: widget.extensions != null ? FileType.custom : FileType.any,
            allowedExtensions: widget.extensions,
          )
              .then((result) {
            if (result == null) return;

            final int sizeInBytes = result.files.first.size;
            final double sizeInMb = sizeInBytes / (1024 * 1024);

            if (widget.limit != null && sizeInMb > widget.limit!) {
              return widget.onComplete(
                  errorMessage: 'File size exceeds ${widget.limit} MB limit.');
            }

            if (result.files.isNotEmpty) {
              widget.textFieldState.controller.text = result.files.single.name;
              widget.onComplete(file: result.files.single);
              return;
            }
          });
        } catch (e) {
          log('Tag: File Picker Error: ${e.toString()}');
        }
      },
    );
  }
}
