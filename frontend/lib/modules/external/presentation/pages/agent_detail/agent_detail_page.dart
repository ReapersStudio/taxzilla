import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/external/presentation/controllers/agent_controller.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/activated_deactivated_button.dart';
import 'package:taxzilla_app/modules/external/presentation/pages/agent_detail/widget/agents_basic_info.dart';
import 'package:taxzilla_app/modules/external/presentation/pages/agent_detail/widget/agents_contact_info.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/app_bar/detail_page_app_bar.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/glassmorphic_body.dart';
import 'package:taxzilla_app/shared/presentation/widgets/profile_picture.dart';
import 'package:ui_kit/layout/common/responsive_view.dart';

class AgentDetailPage extends GetView<AgentController> {
  const AgentDetailPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GlassmorphicBody(
        child: Padding(
          padding: 8.allPadding,
          child: Obx(
            () => controller.isFetchingAgent.value
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DetailPageAppBar(
                        title: TrConstants.agentDetails.tr,
                      ),
                      Padding(
                        padding: 16.horizontalPadding,
                        child: ProfilePicture.edit(
                          image: controller.agent?.value.user?.profilePicture,
                          isHovered: controller.isProfileHovered.value,
                          onHoveredProfile: controller.onHoveredProfilePicture,
                          onTap: controller.pickProfileImage,
                          radius: 32,
                        ),
                      ),
                      8.vspace,
                      Expanded(
                        child: ResponsiveView(
                          desktop: SingleChildScrollView(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Expanded(
                                  child: AgentsBasicInfo(),
                                ),
                                8.hspace,
                                Expanded(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const AgentsContactInfo(),
                                      ActivateDeactivateButton(
                                        isLoading: controller
                                            .isActivatingOrDeactivating.value,
                                        onActivateDeactivate:
                                            controller.onActivateDeactivate,
                                        isActivated:
                                            controller.agent?.value.isActive ??
                                                false,
                                      ),
                                    ],
                                  ),
                                ),
                                8.hspace,
                              ],
                            ),
                          ),
                          mobile: SingleChildScrollView(
                            child: Column(
                              children: [
                                const AgentsBasicInfo(),
                                8.vspace,
                                const AgentsContactInfo(),
                                8.vspace,
                                ActivateDeactivateButton(
                                  isLoading: controller
                                      .isActivatingOrDeactivating.value,
                                  onActivateDeactivate:
                                      controller.onActivateDeactivate,
                                  isActivated:
                                      controller.agent?.value.isActive ?? false,
                                ),
                              ],
                            ),
                          ),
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
