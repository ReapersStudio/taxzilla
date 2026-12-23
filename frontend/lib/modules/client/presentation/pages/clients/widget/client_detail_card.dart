import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/presentation/controller/client_controller.dart';
import 'package:taxzilla_app/modules/client/presentation/pages/clients/widget/account_list.dart';
import 'package:taxzilla_app/modules/client/presentation/pages/clients/widget/client_address_info.dart';
import 'package:taxzilla_app/modules/client/presentation/pages/clients/widget/client_basic_detail.dart';
import 'package:taxzilla_app/modules/client/presentation/pages/clients/widget/client_contact_info.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/app_bar/detail_page_app_bar.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/error_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section.dart';

class ClientDetailCard extends GetView<ClientController> {
  const ClientDetailCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingClient.value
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
                        title: TrConstants.clientDetails.tr,
                      ),
                    ),
                  ],
                ),
                16.vspace,
                Column(
                  children: [
                    if (context.isMobile) ...[
                      const ClientBasicDetail(),
                      16.vspace,
                      Section(
                        title: TrConstants.accounts.tr,
                        children: [
                          AccountList(
                            accounts: controller.accounts,
                            physics: const NeverScrollableScrollPhysics(),
                            onTapAccount: controller.onTapAccount,
                          )
                        ],
                      ),
                      12.vspace,
                    ] else
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Expanded(child: ClientBasicDetail()),
                          8.hspace,
                          Expanded(
                            child: Section(
                              title: TrConstants.accounts.tr,
                              children: [
                                16.vspace,
                                AccountList(
                                  accounts: controller.accounts,
                                  physics: const NeverScrollableScrollPhysics(),
                                  onTapAccount: controller.onTapAccount,
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    if (context.isDesktop) ...[
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Expanded(child: ClientContactInfo()),
                          8.hspace,
                          const Expanded(child: ClientAddressInfo()),
                        ],
                      ),
                    ] else
                      const Column(
                        children: [ClientContactInfo(), ClientAddressInfo()],
                      ),
                    16.vspace,
                    AnimatedSwitcher(
                      duration: 300.ms,
                      child: SizedBox(
                        width: Get.size.width,
                        child: controller.client?.value.isActive == true
                            ? ErrorButton(
                                label: TrConstants.deactivate.tr,
                                onPressed: controller.onActivateDeactivate,
                                isLoading:
                                    controller.isActivatingOrDeactivating.value,
                              )
                            : PrimaryButton(
                                label: TrConstants.activate.tr,
                                onPressed: controller.onActivateDeactivate,
                                isLoading:
                                    controller.isActivatingOrDeactivating.value,
                              ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
    );
  }
}
