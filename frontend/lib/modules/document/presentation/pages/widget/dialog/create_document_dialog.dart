import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_dropzone/flutter_dropzone.dart';
import 'package:extension_kit/extension_kit.dart' hide ThemeExtension;
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/document/presentation/controllers/create_document_controller.dart';
import 'package:taxzilla_app/modules/document/presentation/pages/widget/dialog/preview_card.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/secondary_button.dart';
import 'package:uicons/uicons.dart';

class CreateDocumentDialog extends GetView<CreateDocumentController> {
  final String? accountId;
  final String? parentId;
  final Function() onRefresh;

  const CreateDocumentDialog({
    super.key,
    this.accountId,
    this.parentId,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => AlertDialog(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Upload Document',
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
        content: Container(
          constraints: BoxConstraints(
              maxHeight: context.height,
              maxWidth: context.width,
              minWidth: 600),
          child: Stack(
            children: [
              DropzoneView(
                operation: DragOperation.copy,
                cursor: CursorType.grab,
                onCreated: controller.setDropZoneController,
                onLoaded: () => log('Zone loaded'),
                onError: (String? ev) => log('Error: $ev'),
                onHover: controller.onHover,
                onLeave: controller.onLeave,
                onDropFiles: controller.onDrop,
              ),
              if (controller.files.isEmpty)
                Positioned.fill(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(controller.message.value),
                      16.vspace,
                      ElevatedButton(
                        onPressed: controller.onPickFiles,
                        child: const Text('Browse File'),
                      )
                    ],
                  ),
                )
              else
                Positioned.fill(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GridView.builder(
                          gridDelegate:
                              const SliverGridDelegateWithMaxCrossAxisExtent(
                            maxCrossAxisExtent: 300,
                            mainAxisSpacing: 16,
                            crossAxisSpacing: 16,
                          ),
                          shrinkWrap: true,
                          itemCount: controller.files.length,
                          itemBuilder: (context, index) {
                            return PreviewCard(
                              file: controller.files[index],
                              onRemove: () => controller.onRemoveFile(index),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
        actions: controller.files.isEmpty
            ? []
            : [
                SecondaryButton(
                    label: TrConstants.cancel.tr,
                    onPressed: controller.closeDialog),
                PrimaryButton(
                  onPressed: () => controller.createFile(
                      onRefresh: onRefresh,
                      accountId: accountId,
                      parentId: parentId),
                  isLoading: controller.isCreatingOrUpdatingFile.value,
                  label: TrConstants.upload.tr,
                ),
              ],
      ),
    );
  }
}
