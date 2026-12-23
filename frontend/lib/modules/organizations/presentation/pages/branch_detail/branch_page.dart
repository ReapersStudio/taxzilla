import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/branch_controller.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/branch_detail/widgets/branch_edit_layout.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/branch_detail/widgets/branch_stats_layout.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/glassmorphic_body.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_content_message.dart';
import 'package:ui_kit/ui_kit.dart';

class BranchPage extends GetView<BranchController> {
  const BranchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GlassmorphicBody(
        child: SingleChildScrollView(
          padding: 16.allPadding,
          child: Obx(
            () => controller.isInvalidObjectId.value
                ? const Center(
                    child: NoContentMessage(
                      title: 'Page not found!',
                      message: 'Oops! Something went wrong. Please Try again.',
                      image: AppAssets.empty,
                    ),
                  )
                : ResponsiveView(
                    desktop: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Expanded(
                          flex: 6,
                          child: BranchStatsLayout(),
                        ),
                        16.hspace,
                        const Expanded(
                          flex: 4,
                          child: BranchEditLayout(),
                        ),
                      ],
                    ),
                    mobile: Column(
                      children: [
                        const BranchStatsLayout(),
                        8.vspace,
                        const BranchEditLayout(),
                      ],
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
