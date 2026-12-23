import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cached_network_image_platform_interface/cached_network_image_platform_interface.dart';
import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/home/presentation/widgets/notification_button.dart';
import 'package:taxzilla_app/modules/home/presentation/widgets/quick_action_button.dart';
import 'package:taxzilla_app/modules/home/presentation/widgets/shrinkable_icon_button.dart';
import 'package:taxzilla_app/modules/profile/presentation/controllers/profile_controller.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/taxzilla_logo.dart';
import 'package:uicons/uicons.dart';

class DashboardAppbar extends GetView<ProfileController> {
  final bool canPop;
  final void Function() onTapDp;
  final PopoverController popoverController;
  final void Function()? onTapEnquiry;
  final void Function()? onTapDocuments;
  final void Function()? onTapPayments;
  final void Function() onTapEnquiryToOngoing;
  final void Function() onTapOngoing;
  final void Function() onTapTask;
  final void Function() onTapLogo;
  final void Function() onTabNotification;

  const DashboardAppbar(
      {super.key,
      required this.canPop,
      required this.onTapDp,
      required this.popoverController,
      required this.onTapEnquiryToOngoing,
      required this.onTapOngoing,
      required this.onTapLogo,
      required this.onTapTask,
      this.onTapEnquiry,
      this.onTapDocuments,
      this.onTapPayments,
      required this.onTabNotification});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      actions: [
        InkWell(
          onTap: onTapLogo,
          overlayColor: WidgetStateColor.transparent,
          child: context.isDesktop
              ? SizedBox(
                  height: kToolbarHeight,
                  width: 240,
                  child: Padding(
                    padding: 8.allPadding,
                    child: const Center(
                      child: TaxzillaTextLogo(),
                    ),
                  ),
                )
              : Image.asset(
                  AppAssets.appLogo512x512,
                ),
        ),
        const Spacer(),
        ShrinkableIconButton(
          label: TrConstants.documents.tr,
          icon: UIcons.regularRounded.upload,
          onPressed: onTapDocuments ?? () {},
          tooltip: TrConstants.documents.tr,
        ),
        8.hspace,
        ShrinkableIconButton(
          label: TrConstants.payments.tr,
          icon: UIcons.regularRounded.dollar,
          onPressed: onTapPayments ?? () {},
          tooltip: TrConstants.payments.tr,
        ),
        8.hspace,
        Popover(
          controller: popoverController,
          windowPadding: const EdgeInsets.all(16),
          direction: PopoverDirection.bottomWithRightAligned,
          popupBuilder: (BuildContext context) {
            return Material(
              type: MaterialType.transparency,
              child: Card(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    QuickActionButton(
                      icon: Icon(
                        UIcons.regularRounded.ticket,
                        color: Get.theme.colorScheme.primary,
                      ),
                      onPressed: () {
                        popoverController.close();
                        if (onTapEnquiry != null) {
                          onTapEnquiry!();
                        }
                      },
                      text: TrConstants.enquiry.tr,
                    ),
                    QuickActionButton(
                        icon: Icon(
                          UIcons.regularRounded.archive,
                          color: Get.theme.colorScheme.primary,
                        ),
                        onPressed: () {
                          popoverController.close();
                          onTapEnquiryToOngoing();
                        },
                        text: TrConstants.enquiryOngoing.tr),
                    QuickActionButton(
                      onPressed: () {
                        popoverController.close();
                        onTapOngoing();
                      },
                      icon: Icon(
                        UIcons.regularRounded.badge_check,
                        color: Get.theme.colorScheme.primary,
                      ),
                      text: TrConstants.ongoing.tr,
                    ),
                    QuickActionButton(
                      onPressed: () {
                        popoverController.close();
                        onTapTask();
                      },
                      icon: Icon(
                        UIcons.regularRounded.business_time,
                        color: Get.theme.colorScheme.primary,
                      ),
                      text: TrConstants.task.tr,
                    ),
                  ],
                ),
              ),
            );
          },
          child: ShrinkableIconButton(
            label: TrConstants.work.tr,
            onPressed: () => popoverController.show(),
            icon: UIcons.regularRounded.plus,
            tooltip: TrConstants.work.tr,
          ),
        ),
        const NotificationButton(),
        8.hspace,
        Obx(
          () => InkWell(
            onTap: onTapDp,
            overlayColor: const WidgetStatePropertyAll(Colors.transparent),
            child: Container(
              width: 32,
              height: 32,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                borderRadius: 16.circularBorderRadius,
                color: Get.theme.colorScheme.primary,
              ),
              child: CachedNetworkImage(
                imageUrl: !controller.isFetchingUser.value &&
                        (controller.cognitoUser?.value.picture).isNotNullOrEmpty
                    ? controller.cognitoUser!.value.picture!
                    : AppAssets.employeeAvatar,
                imageRenderMethodForWeb: ImageRenderMethodForWeb.HttpGet,
                fit: BoxFit.cover,
                width: 32,
                height: 32,
                placeholder: (context, url) => Image.asset(
                  AppAssets.employeeAvatar,
                  gaplessPlayback: true,
                  fit: BoxFit.cover,
                ),
                errorWidget: (context, url, error) => Image.asset(
                  AppAssets.employeeAvatar,
                  gaplessPlayback: true,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),
        8.hspace,
      ],
    );
  }
}
