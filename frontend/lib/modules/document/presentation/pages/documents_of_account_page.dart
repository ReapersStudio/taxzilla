import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/document/presentation/controllers/documents_controller.dart';
import 'package:taxzilla_app/modules/document/presentation/pages/widget/document_card.dart';
import 'package:taxzilla_app/modules/document/presentation/pages/widget/document_list.dart';
import 'package:taxzilla_app/shared/presentation/widgets/custom_drawer.dart';

class DocumentsOfAccountPage extends GetView<DocumentsController> {
  const DocumentsOfAccountPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: controller.scaffoldKey,
      backgroundColor: Colors.transparent,
      body: Obx(
        () => controller.isFetchingDocuments.value
            ? const Center(
                child: CircularProgressIndicator.adaptive(),
              )
            : DocumentList(
                title: controller.accountName,
                isPermissionDenied: controller.isPermissionDenied.value,
                files: controller.files,
                folders: controller.folders,
                onTapDocument: controller.onTapDocument,
                onCreateFile: controller.onCreateFile,
                onCreateFolder: controller.onCreateFolder,
                onLongPressDocument: controller.onLongPressDocument,
              ),
      ),
      endDrawer: const CustomDrawer(
        content: DocumentCard(),
      ),
      onEndDrawerChanged: controller.clearDocument,
    );
  }
}
