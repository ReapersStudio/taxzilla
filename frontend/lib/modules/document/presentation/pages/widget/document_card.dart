import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cached_network_image_platform_interface/cached_network_image_platform_interface.dart';
import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/document/presentation/controllers/view_document_controller.dart';
import 'package:taxzilla_app/modules/document/presentation/pages/widget/pdf_view.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_content_message.dart';

class DocumentCard extends GetView<ViewDocumentController> {
  final bool isFromDrawer;
  final bool showBackButton;
  const DocumentCard({
    super.key,
    this.showBackButton = true,
    this.isFromDrawer = true,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Padding(
        padding: 16.allPadding,
        child: controller.isFetchingDocument.value
            ? const Center(
                child: CircularProgressIndicator.adaptive(),
              )
            : Column(
                children: [
                  Row(
                    children: [
                      if (showBackButton) const BackButton(),
                      8.hspace,
                      Expanded(
                        child: Text(
                          controller.document?.value.name ?? 'Document',
                          style: Get.textTheme.titleMedium,
                        ),
                      ),
                      8.hspace,
                      if (controller.document != null)
                        PrimaryButton.small(
                          label: TrConstants.download.tr,
                          onPressed: controller.downloadDocument,
                          isLoading: controller.isDownloading.value,
                        ),
                    ],
                  ),
                  16.vspace,
                  controller.document == null
                      ? const Center(
                          child: Text('No Document Found'),
                        )
                      : controller.isImageFile
                          ? controller.isFetchingLink.value
                              ? const Center(
                                  child: CircularProgressIndicator.adaptive(),
                                )
                              : CachedNetworkImage(
                                  imageUrl: controller.link.value,
                                  imageRenderMethodForWeb:
                                      ImageRenderMethodForWeb.HttpGet,
                                  errorListener: (err) {
                                    log('Tag: Network Image Error: ${err.toString()}');
                                  },
                                )
                          : controller.isDocumentLoading.value
                              ? const Center(
                                  child: CircularProgressIndicator.adaptive(),
                                )
                              : controller.isPdfFile
                                  ? isFromDrawer
                                      ? PdfViewCard(
                                          height: Get.size.height,
                                          page:
                                              '${controller.currentPage.value}/${controller.totalPage.value}',
                                          controller:
                                              controller.pdfController!.value,
                                          onPageChanged:
                                              controller.onPageChanged,
                                          onDocumentLoaded:
                                              controller.onDocumentLoaded,
                                        )
                                      : Expanded(
                                          child: PdfViewCard(
                                            page:
                                                '${controller.currentPage.value}/${controller.totalPage.value}',
                                            controller:
                                                controller.pdfController!.value,
                                            onPageChanged:
                                                controller.onPageChanged,
                                            onDocumentLoaded:
                                                controller.onDocumentLoaded,
                                          ),
                                        )
                                  : Center(
                                      child: NoContentMessage(
                                        title: 'Download to View document',
                                        actionButtonName:
                                            TrConstants.download.tr,
                                        image: AppAssets.downloadIcon,
                                        onPressed: controller.downloadDocument,
                                        showBackButton: false,
                                      ),
                                    ),
                ],
              ),
      ),
    );
  }
}
