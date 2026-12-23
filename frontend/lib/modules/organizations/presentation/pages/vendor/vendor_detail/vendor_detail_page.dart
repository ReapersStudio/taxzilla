import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/vendor_controller.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/vendor/vendor_detail/vendor_other_info.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/vendor/vendor_detail/widget/vendors_basic_info.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/vendor/vendor_detail/widget/vendors_contact_info.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/app_bar/detail_page_app_bar.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/activated_deactivated_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/glassmorphic_body.dart';
import 'package:taxzilla_app/shared/presentation/widgets/profile_picture.dart';
import 'package:ui_kit/layout/common/responsive_view.dart';

class VendorDetailPage extends GetView<VendorController> {
  const VendorDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GlassmorphicBody(
        child: Padding(
          padding: 8.allPadding,
          child: Obx(
            () => controller.isFetchingVendor.value
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DetailPageAppBar(
                        title: TrConstants.vendorDetail.tr,
                      ),
                      Padding(
                        padding: 16.verticalPadding,
                        child: Row(
                          children: [
                            ProfilePicture.edit(
                              image:
                                  controller.vendor?.value.user?.profilePicture,
                              isHovered: controller.isProfileHovered.value,
                              onHoveredProfile:
                                  controller.onHoveredProfilePicture,
                              onTap: controller.pickProfileImage,
                              radius: 32,
                            ),
                            12.hspace,
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    controller.vendor?.value.user?.name
                                            ?.fullName ??
                                        '',
                                    style: Get.textTheme.titleMedium,
                                  ),
                                  Text(
                                    controller.vendor?.value.user?.email ?? '',
                                    style: Get.textTheme.bodyMedium,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      8.vspace,
                      Expanded(
                        child: ResponsiveView(
                          desktop: SingleChildScrollView(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const VendorsBasicInfo(),
                                      16.vspace,
                                      const VendorsContactInfo(),
                                      16.vspace,
                                    ],
                                  ),
                                ),
                                8.hspace,
                                Expanded(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const VendorOtherInfo(),
                                      16.vspace,
                                      ActivateDeactivateButton(
                                        isLoading: controller
                                            .isActivatingOrDeactivating.value,
                                        onActivateDeactivate:
                                            controller.onActivateDeactivate,
                                        isActivated:
                                            controller.vendor?.value.isActive ??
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
                            child: Padding(
                              padding: 8.allPadding,
                              child: Column(
                                children: [
                                  const VendorsBasicInfo(),
                                  8.vspace,
                                  const VendorsContactInfo(),
                                  8.vspace,
                                  const VendorOtherInfo(),
                                  8.vspace,
                                  ActivateDeactivateButton(
                                    isLoading: controller
                                        .isActivatingOrDeactivating.value,
                                    onActivateDeactivate:
                                        controller.onActivateDeactivate,
                                    isActivated:
                                        controller.vendor?.value.isActive ??
                                            false,
                                  ),
                                ],
                              ),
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
