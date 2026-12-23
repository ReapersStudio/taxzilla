import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/document/domain/resources/file_type.dart';
import 'package:taxzilla_app/modules/tasks/domain/resources/enum/review_status.dart';
import 'package:taxzilla_app/modules/jobs/presentation/controllers/ongoing_task_controller.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/error_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_content_message.dart';

class DocumentsOfOngoingTask extends GetView<OngoingTaskController> {
  const DocumentsOfOngoingTask({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingDocuments.value
          ? const Center(
              child: CircularProgressIndicator.adaptive(),
            )
          : controller.documents.isEmpty
              ? const Center(
                  child: NoContentMessage(
                    title: 'No Documents Found',
                    showBackButton: false,
                  ),
                )
              : ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: controller.documents.length,
                  itemBuilder: (context, index) {
                    final CustomFileType? fileType =
                        controller.documents[index].fileType.toCustomFileType();

                    return Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () => controller
                            .onTapDocument(controller.documents[index]),
                        borderRadius: 16.circularBorderRadius,
                        child: Padding(
                          padding: 16.horizontalPadding,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset(
                                fileType?.thumbnail ?? AppAssets.file,
                                height: 96,
                                width: 96,
                              ),
                              Expanded(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      controller.documents[index].name ?? '',
                                      style: Get.theme.textTheme.titleSmall,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      textAlign: TextAlign.start,
                                    ),
                                    if (controller.documents[index].review ==
                                        null) ...[
                                      8.vspace,
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          PrimaryButton.small(
                                            label: TrConstants.approve.tr,
                                            isLoading: controller
                                                .isApprovingOrRejecting.value,
                                            onPressed: () => controller
                                                .approveDocument(controller
                                                    .documents[index].id),
                                          ),
                                          4.hspace,
                                          ErrorButton.small(
                                            label: TrConstants.reject.tr,
                                            isLoading: controller
                                                .isApprovingOrRejecting.value,
                                            onPressed: () =>
                                                controller.onRejectDocument(
                                              controller.documents[index],
                                            ),
                                          ),
                                        ],
                                      )
                                    ]
                                  ],
                                ),
                              ),
                              4.hspace,
                              if (controller.documents[index].review != null)
                                Container(
                                  height: AppSizes.smallButton,
                                  width: 100,
                                  decoration: BoxDecoration(
                                    color: controller
                                                .documents[index].review?.status
                                                ?.toReviewStatus() ==
                                            ReviewStatus.rejected
                                        ? Get.theme.colorScheme.error
                                        : Get.theme.colorScheme.primary,
                                    borderRadius:
                                        AppSizes.button.allCircularBorderRadius,
                                  ),
                                  child: Center(
                                    child: Text(
                                      controller.documents[index].review?.status
                                              ?.toReviewStatus()
                                              ?.name ??
                                          '',
                                      style: Get.theme.textTheme.labelMedium
                                          ?.copyWith(color: Colors.black),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
