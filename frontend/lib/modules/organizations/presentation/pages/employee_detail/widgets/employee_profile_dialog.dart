import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/employee_controller.dart';
import 'package:taxzilla_app/shared/presentation/widgets/profile_picture_preview_card.dart';

class EmployeeProfileDialog extends GetView<EmployeeController> {
  const EmployeeProfileDialog({super.key});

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
