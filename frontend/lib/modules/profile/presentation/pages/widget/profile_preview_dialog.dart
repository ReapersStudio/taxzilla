import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/profile/presentation/controllers/profile_controller.dart';
import 'package:taxzilla_app/shared/presentation/widgets/profile_picture_preview_card.dart';

class ProfilePreviewDialog extends GetView<ProfileController> {
  const ProfilePreviewDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => ProfilePicturePreviewCard(
        file: controller.selectedFile!.value.bytes!,
        isUploading: controller.isUpdatingProfile.value,
        onUpload: controller.updateEmployeeProfilePicture,
      ),
    );
  }
}
