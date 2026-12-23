import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/external/presentation/controllers/agent_controller.dart';
import 'package:taxzilla_app/shared/presentation/widgets/profile_picture_preview_card.dart';

class AgentProfileDialog extends GetView<AgentController> {
  const AgentProfileDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => ProfilePicturePreviewCard(
        file: controller.selectedFile!.value.bytes!,
        isUploading: controller.isUpdatingProfile.value,
        onUpload: controller.updateAgentProfilePicture,
      ),
    );
  }
}
