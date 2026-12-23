import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/document/presentation/controllers/create_document_controller.dart';
import 'package:taxzilla_app/modules/document/presentation/pages/widget/create_file_card.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/secondary_button.dart';
import 'package:uicons/uicons.dart';

class CreateFileDialog extends GetView<CreateDocumentController> {
  final bool isUpdate;
  final String? accountId;
  final String? parentId;
  final String? documentId;
  final Function() onRefresh;

  const CreateFileDialog({
    super.key,
    this.accountId,
    required this.onRefresh,
    this.isUpdate = false,
    this.documentId,
    this.parentId,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => AlertDialog(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              isUpdate ? TrConstants.updateFile.tr : TrConstants.createFile.tr,
              style: context.textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            IconButton(
              onPressed: controller.closeDialog,
              icon: Icon(
                UIcons.regularRounded.cross,
                size: 16,
              ),
            ),
          ],
        ),
        content: CreateFileCard(
          nameState: controller.nameState.value,
          descriptionState: controller.descriptionState.value,
          isUpdate: isUpdate,
          fileState: controller.fileState.value,
          onSelectFile: controller.handleFile,
          limit: 1,
        ),
        actions: [
          SecondaryButton(
              label: TrConstants.cancel.tr, onPressed: controller.closeDialog),
          PrimaryButton(
            onPressed: () => isUpdate
                ? controller.updateFile(onRefresh: onRefresh)
                : controller.createFile(
                    onRefresh: onRefresh,
                    accountId: accountId,
                    parentId: parentId),
            isLoading: controller.isCreatingOrUpdatingFile.value,
            label: isUpdate ? TrConstants.update.tr : TrConstants.create.tr,
          ),
        ],
      ),
    );
  }
}
