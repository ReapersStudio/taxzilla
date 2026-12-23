import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/secondary_button.dart';
import 'package:uicons/uicons.dart';

class ProfilePicturePreviewCard extends StatelessWidget {
  final Uint8List file;
  final bool isUploading;
  final Function() onUpload;

  const ProfilePicturePreviewCard({
    super.key,
    required this.file,
    required this.isUploading,
    required this.onUpload,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            TrConstants.profilePicture.tr,
            style: context.theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          IconButton(
            onPressed: Get.back,
            icon: Icon(
              UIcons.regularRounded.cross,
              size: 16,
            ),
          ),
        ],
      ),
      content: SizedBox(
        child: Center(
          child: Image.memory(file),
        ),
      ),
      actions: [
        SecondaryButton.small(
            label: TrConstants.cancel.tr, onPressed: Get.back),
        SizedBox(
          height: AppSizes.smallButton,
          child: PrimaryButton.small(
              label: TrConstants.upload.tr,
              isLoading: isUploading,
              onPressed: onUpload),
        ),
      ],
    );
  }
}
