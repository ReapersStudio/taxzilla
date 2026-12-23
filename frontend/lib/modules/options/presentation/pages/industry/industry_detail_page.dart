import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/industry_detail_controller.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/industry/widgets/sub_industry/create_sub_industry_card.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/industry/widgets/sub_industry/sub_industries_filter_card.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/industry/widgets/sub_industry/sub_industries_table.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/app_bar/detail_page_app_bar.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/shrinkable_primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/custom_drawer.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/glassmorphic_body.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_content_message.dart';
import 'package:uicons/uicons.dart';

class IndustryDetailPage extends GetView<IndustryDetailController> {
  const IndustryDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: controller.scaffoldKey,
      body: GlassmorphicBody(
        child: Padding(
          padding: 8.allPadding,
          child: Obx(
            () => controller.isFetchingIndustry.value
                ? const Center(
                    child: CircularProgressIndicator.adaptive(),
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: DetailPageAppBar(
                              title: TrConstants.subIndustry.tr,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12.0,
                            ),
                            child: Popover(
                              controller: controller.popoverController,
                              direction: PopoverDirection.center,
                              popupBuilder: (context) {
                                return const SubIndustriesFilterCard();
                              },
                              child: IconButton(
                                onPressed: controller.popoverController.show,
                                icon: Icon(
                                  UIcons.regularStraight.filter,
                                ),
                              ),
                            ),
                          ),
                          ShrinkablePrimaryButton(
                            onPressed: controller.isPermissionDenied.value
                                ? null
                                : controller.openDrawer,
                            label: 'New Sub-Industry',
                            icon: UIcons.regularRounded.plus,
                          ),
                        ],
                      ),
                      16.vspace,
                      const Expanded(child: SubIndustriesTable()),
                      if (!controller.isFetchingSubIndustries.value &&
                          controller.subIndustries.isEmpty)
                        Expanded(
                          child: NoContentMessage(
                            title: 'No Sub-Industries Found',
                            message: 'Retry with different filter.',
                            image: AppAssets.empty,
                            showBackButton: false,
                            actionButtonName: TrConstants.clearFilter.tr,
                            onPressed: controller.onFilterClear,
                          ),
                        ),
                    ],
                  ),
          ),
        ),
      ),
      endDrawer: const CustomDrawer(
        content: CreateSubIndustryCard(),
      ),
      onEndDrawerChanged: (value) => controller.clear(),
    );
  }
}
