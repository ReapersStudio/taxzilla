import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/presentation/controller/client_controller.dart';
import 'package:taxzilla_app/shared/presentation/widgets/profile_picture_preview_card.dart';

class ClientProfileDialog extends GetView<ClientController> {
  const ClientProfileDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => ProfilePicturePreviewCard(
        file: controller.selectedFile!.value.bytes!,
        isUploading: controller.isUpdatingProfile.value,
        onUpload: controller.updateProfilePicture,
      ),
    );
  }
}
