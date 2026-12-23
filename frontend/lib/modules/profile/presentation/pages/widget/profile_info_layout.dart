import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:flutter_layout_grid/flutter_layout_grid.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/modules/profile/presentation/controllers/profile_controller.dart';
import 'package:taxzilla_app/modules/profile/presentation/pages/widget/profile_edit_layout.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/secondary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/card/hoverable_card.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text.dart';
import 'package:taxzilla_app/shared/presentation/widgets/profile_picture.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section_title.dart';

class ProfileInfoLayout extends GetView<ProfileController> {
  const ProfileInfoLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        children: [
          SectionTitle.large(title: TrConstants.profile.tr),
          8.vspace,
          controller.isFetchingUser.value
              ? const Center(
                  child: CircularProgressIndicator(),
                )
              : HoverableCard(
                  child: Padding(
                    padding: 16.allPadding,
                    child: Column(
                      children: [
                        Row(
                          children: [
                            ProfilePicture(
                              image: controller.cognitoUser?.value.picture,
                              isHovered:
                                  controller.isHoveredProfilePicture.value,
                              onHoveredProfile:
                                  controller.onHoveredProfilePicture,
                              onTap: controller.pickProfileImage,
                            ),
                            16.hspace,
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    controller.cognitoUser?.value.name ?? '',
                                    style: Get.textTheme.bodyLarge,
                                  ),
                                  8.vspace,
                                  Text(
                                    controller.cognitoUser?.value.email ?? '',
                                    style: Get.textTheme.bodyMedium,
                                  ),
                                ],
                              ),
                            ),
                            16.hspace,
                            if (!controller.isEdit.value)
                              PrimaryButton.small(
                                label: TrConstants.edit.tr,
                                onPressed: controller.onEdit,
                              )
                            else ...[
                              SecondaryButton.small(
                                label: TrConstants.cancel.tr,
                                onPressed: controller.onEdit,
                              ),
                              16.hspace,
                              PrimaryButton.small(
                                label: TrConstants.save.tr,
                                onPressed: controller.updateUser,
                                isLoading: controller.isUpdatingUser.value,
                              )
                            ]
                          ],
                        ),
                        24.vspace,
                        !controller.isEdit.value
                            ? LayoutGrid(
                                columnSizes:
                                    context.isMobile ? [1.fr] : [1.fr, 1.fr],
                                rowSizes: context.isMobile
                                    ? const [auto, auto, auto, auto]
                                    : const [auto, auto],
                                rowGap: context.isMobile ? 16 : 24,
                                columnGap: 24,
                                children: [
                                  LabeledText(
                                    label: TrConstants.fullName.tr,
                                    text: controller.user?.value.name.fullName,
                                  ),
                                  LabeledText(
                                    label: TrConstants.gender.tr,
                                    text: controller.user?.value.gender ?? '--',
                                  ),
                                  LabeledText(
                                    label: TrConstants.address.tr,
                                    text: controller.user?.value.address
                                        ?.formatAddress(),
                                  ),
                                  LabeledText(
                                    label: TrConstants.dateOfBirth.tr,
                                    text: controller
                                        .user?.value.dob?.toDDMMMYYYYDay,
                                  ),
                                ],
                              )
                            : const ProfileEditLayout(),
                      ],
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}
