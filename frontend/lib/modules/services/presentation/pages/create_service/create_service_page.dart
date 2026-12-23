import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/services/presentation/controllers/service_controller.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/service_detail/widgets/assign_to_layout.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/service_detail/widgets/basic_info.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/service_detail/widgets/process_list.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/service_detail/widgets/compliant_services_layout.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/service_detail/widgets/recur_period_card.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/service_detail/widgets/repeat_type_card.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/app_bar/detail_page_app_bar.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/glassmorphic_body.dart';
import 'package:ui_kit/ui_kit.dart';

class CreateServicePage extends GetView<ServiceController> {
  const CreateServicePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GlassmorphicBody(
        child: Obx(
          () => controller.isFetchingService.value
              ? const Center(
                  child: CircularProgressIndicator.adaptive(),
                )
              : SingleChildScrollView(
                  child: Padding(
                    padding: 16.allPadding,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        DetailPageAppBar(
                          title: TrConstants.createService.tr,
                          backButton: true,
                        ),
                        16.vspace,
                        ResponsiveView(
                          desktop: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const ServiceBasicInfo(),
                                    16.vspace,
                                    const RepeatTypeCard(),
                                    16.vspace,
                                    const ProcessList(),
                                    16.vspace,
                                    const AssignToLayout(),
                                  ],
                                ),
                              ),
                              16.hspace,
                              Expanded(
                                child: Column(
                                  children: [
                                    const RecurPeriodCard(),
                                    16.vspace,
                                    const CompliantServicesLayout(
                                        isCreate: true),
                                    16.vspace,
                                  ],
                                ),
                              ),
                            ],
                          ),
                          mobile: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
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
                              const CompliantServicesLayout(isCreate: true),
                              16.vspace,
                            ],
                          ),
                        ),
                        16.vspace,
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Expanded(
                              child: SizedBox(
                                height: AppSizes.button,
                                width: context.width,
                                child: PrimaryButton(
                                  onPressed: controller.createOrUpdateService,
                                  isLoading:
                                      controller.isCreatingService.value ||
                                          controller.isUpdating.value,
                                  label: controller.service != null
                                      ? TrConstants.updateService.tr
                                      : TrConstants.createService.tr,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}
