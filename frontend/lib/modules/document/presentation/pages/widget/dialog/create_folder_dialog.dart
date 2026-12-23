import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/document/presentation/controllers/create_document_controller.dart';
import 'package:taxzilla_app/modules/document/presentation/pages/widget/create_folder_card.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/secondary_button.dart';
import 'package:uicons/uicons.dart';

class CreateFolderDialog extends GetView<CreateDocumentController> {
  final String accountId;
  final String? parentId;
  final Function() onRefresh;
  final bool isUpdate;

  const CreateFolderDialog({
    super.key,
    required this.accountId,
    required this.onRefresh,
    this.parentId,
    this.isUpdate = false,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => AlertDialog(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              isUpdate
                  ? TrConstants.updateFolder.tr
                  : TrConstants.createFolder.tr,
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
        content: CreateFolderCard(
          nameState: controller.folderNameState.value,
          descriptionState: controller.folderDescriptionState.value,
          isUpdate: isUpdate,
        ),
        actions: [
          SecondaryButton(
              label: TrConstants.cancel.tr, onPressed: controller.closeDialog),
          PrimaryButton(
            onPressed: () => isUpdate
                ? controller.updateFolder(onRefresh: onRefresh)
                : controller.createFolder(
                    accountId: accountId,
                    onRefresh: onRefresh,
                    parentId: parentId,
                  ),
            isLoading: controller.isCreatingOrUpdatingFolder.value,
            label: isUpdate ? TrConstants.update.tr : TrConstants.create.tr,
          ),
        ],
      ),
    );
  }
}
