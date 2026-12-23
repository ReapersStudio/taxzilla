import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/services/presentation/controllers/service_controller.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/required_documents/required_docs_page.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/service_detail/pricing/service_pricing_page.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/service_detail/widgets/assign_to_layout.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/service_detail/widgets/basic_info.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/service_detail/widgets/compliant_services_layout.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/service_detail/widgets/process_list.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/service_detail/widgets/recur_period_card.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/service_detail/widgets/repeat_type_card.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/service_detail/widgets/service_action_buttons.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/service_detail/widgets/service_action_card.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/app_bar/detail_page_app_bar.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/custom_tab_bar.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/glassmorphic_body.dart';
import 'package:ui_kit/layout/common/responsive_view.dart';

class ServiceDetailPage extends GetView<ServiceController> {
  const ServiceDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GlassmorphicBody(
        child: Obx(
          () => controller.isFetchingService.value
              ? const Center(
                  child: CircularProgressIndicator.adaptive(),
                )
              : Padding(
                  padding: 16.allPadding,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      DetailPageAppBar(
                        title: controller.service?.value.name ??
                            TrConstants.createService.tr,
                      ),
                      16.vspace,
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CustomTabBar(
                              tabController: controller.tabController,
                              selectedIndex: controller.selectedTab.value,
                              onSelected: controller.onChangeTab,
                              tabs: [
                                TrConstants.details.tr,
                                TrConstants.pricing.tr,
                                TrConstants.requiredDocuments.tr,
                              ],
                            ),
                            Expanded(
                              child: TabBarView(
                                physics: const NeverScrollableScrollPhysics(),
                                controller: controller.tabController,
                                children: [
                                  SingleChildScrollView(
                                    child: ResponsiveView(
                                      desktop: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          if (controller
                                                  .service?.value.isApproved ==
                                              false) ...[
                                            ServiceActionCard(
                                              onApprove:
                                                  controller.approveService,
                                              onReject:
                                                  controller.onRejectService,
                                              isApproving:
                                                  controller.isApproving.value,
                                              isRejecting:
                                                  controller.isRejecting.value,
                                              showActionButtons: controller
                                                  .canApproveOrRejectService,
                                            ),
                                            16.vspace,
                                          ],
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    const ServiceBasicInfo(),
                                                    16.vspace,
                                                    const RepeatTypeCard(),
                                                    16.vspace,
                                                    const ProcessList(),
                                                    16.vspace,
                                                    const AssignToLayout(),
                                                    16.vspace,
                                                  ],
                                                ),
                                              ),
                                              8.hspace,
                                              Expanded(
                                                child: Column(
                                                  children: [
                                                    const RecurPeriodCard(),
                                                    16.vspace,
                                                    const CompliantServicesLayout(),
                                                    16.vspace,
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                          16.vspace,
                                          const ServiceActionButtons(),
                                        ],
                                      ),
                                      mobile: Column(
                                        children: [
                                          if (controller
                                                  .service?.value.isApproved ==
                                              false) ...[
                                            ServiceActionCard(
                                              onApprove:
                                                  controller.approveService,
                                              onReject:
                                                  controller.onRejectService,
                                              isApproving:
                                                  controller.isApproving.value,
                                              isRejecting:
                                                  controller.isRejecting.value,
                                              showActionButtons: controller
                                                  .canApproveOrRejectService,
                                            ),
                                            16.vspace,
                                          ],
                                          const ServiceBasicInfo(),
                                          16.vspace,
                                          const RepeatTypeCard(),
                                          16.vspace,
                                          const ProcessList(),
                                          16.vspace,
                                          const AssignToLayout(),
                                          16.vspace,
                                          const RecurPeriodCard(),
                                          16.vspace,
                                          const CompliantServicesLayout(),
                                          16.vspace,
                                          const ServiceActionButtons(),
                                        ],
                                      ),
                                    ),
                                  ),
                                  const ServicePricingPage(),
                                  const RequiredDocsPage(),
                                ],
                              ),
                            ),
                            16.vspace,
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
