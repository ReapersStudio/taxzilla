import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/industries_controller.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/industry/widgets/industry/create_industry_card.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/industry/widgets/industry/industries_filter_card.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/industry/widgets/industry/industries_table.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/shrinkable_primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/custom_drawer.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/glassmorphic_body.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_content_message.dart';
import 'package:uicons/uicons.dart';

class IndustriesPage extends GetView<IndustriesController> {
  const IndustriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: controller.scaffoldKey,
      body: GlassmorphicBody(
        child: Padding(
          padding: context.m.allPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Obx(
                () => Row(
                  children: [
                    Expanded(
                      child: Text(
                        TrConstants.industry.tr,
                        style: Get.textTheme.titleLarge
                            ?.copyWith(fontWeight: FontWeight.bold),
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
                          return const IndustriesFilterCard();
                        },
                        child: IconButton(
                          onPressed: controller.isPermissionDenied.value
                              ? null
                              : controller.popoverController.show,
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
                      label: 'New Industry',
                      icon: UIcons.regularRounded.plus,
                    ),
                  ],
                ),
              ),
              16.vspace,
              const Expanded(
                child: IndustriesTable(),
              ),
              if (!controller.isFetchingIndustries.value &&
                  controller.industries.isEmpty)
                Expanded(
                  child: NoContentMessage(
                    title: 'No Industries Found',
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
      endDrawer: const CustomDrawer(
        content: CreateIndustryCard(),
      ),
      // onEndDrawerChanged: (value) => controller.clear(),
    );
  }
}
