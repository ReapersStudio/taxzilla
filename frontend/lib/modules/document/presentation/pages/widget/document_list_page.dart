import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/document/presentation/controllers/folder_controller.dart';
import 'package:taxzilla_app/modules/document/presentation/pages/widget/document_card.dart';
import 'package:taxzilla_app/modules/document/presentation/pages/widget/document_list.dart';
import 'package:taxzilla_app/shared/presentation/widgets/custom_drawer.dart';

class DocumentListPage extends GetView<FolderController> {
  const DocumentListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: controller.scaffoldKey,
      body: Obx(
        () => controller.isFetchingDocuments.value
            ? const Center(
                child: CircularProgressIndicator.adaptive(),
              )
            : DocumentList(
                showBackButton: true,
                onBackButtonClick: controller.onBack,
                isPermissionDenied: controller.isPermissionDenied.value,
                title: controller.folderName,
                folders: controller.folders,
                files: controller.files,
                onTapDocument: controller.onTapDocument,
                onCreateFile: () => controller.onCreateFile(
                    onRefresh: () => controller.getDocuments()),
                onCreateFolder: () => controller.onCreateFolder(
                    onRefresh: () => controller.getDocuments()),
                onLongPressDocument: (document) =>
                    controller.onLongPressDocument(document,
                        onRefresh: () => controller.getDocuments()),
              ),
      ),
      endDrawer: const CustomDrawer(
        content: DocumentCard(),
      ),
      onEndDrawerChanged: controller.clearDocument,
    );
  }
}
