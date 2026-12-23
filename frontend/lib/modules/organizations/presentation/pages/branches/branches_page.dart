import 'dart:math';

import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/branches_controller.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/branches/widgets/branch_filter_card.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/branches/widgets/branch_list.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/branches/widgets/create_branch_card.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/shrinkable_primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/glassmorphic_body.dart';
import 'package:uicons/uicons.dart';

class BranchesPage extends GetView<BranchesController> {
  const BranchesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: controller.scaffoldKey,
      drawerEnableOpenDragGesture: false,
      body: GlassmorphicBody(
        child: SingleChildScrollView(
          padding: context.m.allPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Obx(
                () => Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Branches',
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
                          return const BranchFilterCard();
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
                      label: TrConstants.newBranch.tr,
                      icon: UIcons.regularRounded.plus,
                    ),
                  ],
                ),
              ),
              16.vspace,
              const BranchList()
            ],
          ),
        ),
      ),
      endDrawer: Padding(
        padding: 16.allPadding,
        child: Drawer(
          backgroundColor: Colors.transparent,
          width: min(AppSizes.drawer, context.width - 32),
          child: const Card(
            margin: EdgeInsets.zero,
            child: CreateBranchCard(),
          ),
        ),
      ),
      onEndDrawerChanged: (value) => controller.clear(),
    );
  }
}
