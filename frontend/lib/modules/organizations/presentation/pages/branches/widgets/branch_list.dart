import 'dart:math';

import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/branches_controller.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/theme_colors_extension.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_content_message.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_permission_message.dart';

class BranchList extends GetView<BranchesController> {
  const BranchList({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        int? hoveredCardIndex = controller.hoveredCardIndex.value;
        return controller.isFetchingBranches.value
            ? const Center(
                child: CircularProgressIndicator.adaptive(),
              )
            : controller.branches.isEmpty
                ? Center(
                    child: controller.isPermissionDenied.value
                        ? const NoPermissionMessage()
                        : NoContentMessage(
                            title: 'No Branches Found',
                            message: 'Retry with different filter.',
                            image: AppAssets.empty,
                            showBackButton: false,
                            actionButtonName: TrConstants.createBranch.tr,
                            onPressed: controller.openDrawer,
                          ),
                  )
                : GridView.builder(
                    shrinkWrap: true,
                    itemCount: controller.branches.length,
                    padding: const EdgeInsets.all(8.0),
                    controller: ScrollController(
                      keepScrollOffset: true,
                    ),
                    gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                      childAspectRatio: AppSizes.goldenAspectRatio,
                      maxCrossAxisExtent: min(context.width, 425),
                      mainAxisSpacing: 8.0,
                      crossAxisSpacing: 8.0,
                    ),
                    itemBuilder: (_, int index) {
                      return Card(
                        color: controller.branches[index].isActive != true
                            ? Get.theme
                                .extension<AppThemeColors>()!
                                .otpPinFillColor
                            : null,
                        margin:
                            hoveredCardIndex == index ? EdgeInsets.zero : null,
                        child: InkWell(
                          borderRadius:
                              AppSizes.borderRadius.circularBorderRadius,
                          onTap: () => controller
                              .openBranch(controller.branches[index].id),
                          onHover: (isHovered) =>
                              controller.hoveredOnBranchCard(isHovered, index),
                          child: Padding(
                            padding: 12.allPadding,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  controller.branches[index].name ?? '',
                                  style: Get.textTheme.titleLarge,
                                ),
                                Text(
                                  controller.branches[index].description ?? '',
                                  style: Get.textTheme.labelSmall,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      controller
                                              .branches[index].address?.line1 ??
                                          '',
                                      style: Get.textTheme.bodySmall,
                                    ),
                                    Text(
                                      controller
                                              .branches[index].address?.line2 ??
                                          '',
                                      style: Get.textTheme.bodySmall,
                                    ),
                                    Row(
                                      children: [
                                        Text(
                                          controller.branches[index].address
                                                  ?.district ??
                                              '',
                                          style: Get.textTheme.bodySmall,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        8.hspace,
                                        Expanded(
                                          child: Text(
                                            controller.branches[index].address
                                                    ?.state ??
                                                '',
                                            style: Get.textTheme.bodySmall,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Text(
                                          controller.branches[index].address
                                                  ?.country ??
                                              '',
                                          style: Get.textTheme.bodySmall,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        8.hspace,
                                        Expanded(
                                          child: Text(
                                            (controller.branches[index].address
                                                        ?.pincode ??
                                                    '')
                                                .toString(),
                                            style: Get.textTheme.bodySmall,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      controller.branches[index].email ?? '',
                                      style: Get.textTheme.bodyMedium,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    8.hspace,
                                    Expanded(
                                      child: Text(
                                        (controller
                                                    .branches[index]
                                                    .contactNumbers?[0]
                                                    .number ??
                                                '')
                                            .toString(),
                                        style: Get.textTheme.bodyMedium,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
      },
    );
  }
}
