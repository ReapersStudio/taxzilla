import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/employee_controller.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employee_detail/permission/permissions_page.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employee_detail/widgets/activate_deactivate_button.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employee_detail/widgets/employee_info_layout.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employee_detail/widgets/employee_overview_layout.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/app_bar/detail_page_app_bar.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/secondary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/custom_tab_bar.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/glassmorphic_body.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_content_message.dart';
import 'package:ui_kit/ui_kit.dart';
import 'package:uicons/uicons.dart';

class EmployeeDetailPage extends GetView<EmployeeController> {
  const EmployeeDetailPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GlassmorphicBody(
        child: Padding(
          padding: 16.allPadding,
          child: Obx(
            () => controller.isFetchingEmployee.value
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : controller.employee == null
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
                            title: TrConstants.employeeDetails.tr,
                            trailing: controller.selectedTab.value == 0
                                ? null
                                : PrimaryButton.small(
                                    label: 'Apply Designation Permissions',
                                    isLoading:
                                        controller.isApplyingPermissions.value,
                                    onPressed:
                                        controller.applyDesignationPermissions,
                                  ),
                          ),
                          Expanded(
                            child: Column(
                              children: [
                                8.vspace,
                                CustomTabBar(
                                  tabController: controller.tabController,
                                  selectedIndex: controller.selectedTab.value,
                                  onSelected: controller.onChangeTab,
                                  tabs: [
                                    TrConstants.details.tr,
                                    TrConstants.permissions.tr
                                  ],
                                ),
                                Expanded(
                                  child: TabBarView(
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    controller: controller.tabController,
                                    children: [
                                      ResponsiveView(
                                        desktop: SingleChildScrollView(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  const Expanded(
                                                    flex: 13,
                                                    child:
                                                        EmployeeOverviewLayout(),
                                                  ),
                                                  8.hspace,
                                                  Expanded(
                                                    flex: 7,
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      children: [
                                                        const EmployeeInfoLayout(),
                                                        const Divider(
                                                          indent: 16,
                                                          endIndent: 16,
                                                          height: 16,
                                                        ),
                                                        Padding(
                                                          padding: 8.allPadding,
                                                          child: SizedBox(
                                                            width:
                                                                Get.size.width,
                                                            child:
                                                                SecondaryButton(
                                                              icon: UIcons
                                                                  .regularRounded
                                                                  .key,
                                                              label:
                                                                  'Reset Password',
                                                              onPressed: controller
                                                                  .onResetPassword,
                                                            ),
                                                          ),
                                                        ),
                                                        Padding(
                                                          padding: 8
                                                              .horizontalPadding,
                                                          child:
                                                              const ActivateDeactivateButton(),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  8.hspace,
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                        mobile: SingleChildScrollView(
                                          child: Column(
                                            children: [
                                              const EmployeeOverviewLayout(),
                                              8.vspace,
                                              const EmployeeInfoLayout(),
                                              8.vspace,
                                              const ActivateDeactivateButton(),
                                            ],
                                          ),
                                        ),
                                      ),
                                      const PermissionsPage(),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
          ),
        ),
      ),
    );
  }
}
