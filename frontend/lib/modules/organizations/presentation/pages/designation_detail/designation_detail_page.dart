import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/designation_controller.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employee_detail/permission/permissions_page.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/app_bar/detail_page_app_bar.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/glassmorphic_body.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_content_message.dart';

class DesignationDetailPage extends GetView<DesignationController> {
  const DesignationDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GlassmorphicBody(
        child: Padding(
          padding: 16.allPadding,
          child: Obx(
            () => controller.isFetchingDesignation.value
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : controller.isInvalidObjectId.value
                    ? Center(
                        child: NoContentMessage(
                          title: TrConstants.pageNotFound.tr,
                          message: TrConstants.somethingWentWrong.tr,
                          image: AppAssets.empty,
                        ),
                      )
                    : Column(
                        children: [
                          DetailPageAppBar(
                            title: TrConstants.designationPermissions.tr,
                            trailing: PrimaryButton.small(
                              label: TrConstants.applyToAll.tr,
                              isLoading: controller.isApplyingPermissions.value,
                              onPressed: controller.applyToAllEmployees,
                            ),
                          ),
                          const Expanded(child: PermissionsPage()),
                        ],
                      ),
          ),
        ),
      ),
    );
  }
}
