import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/enum/user_type.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/vendors_controller.dart';
import 'package:taxzilla_app/shared/domain/entities/user.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/profile_picture.dart';
import 'package:taxzilla_app/shared/presentation/widgets/tas_alert_dialog_box.dart';
import 'package:uicons/uicons.dart';

class ExistingVendorsDialog extends GetView<VendorsController> {
  final String error;
  final List<User> users;

  const ExistingVendorsDialog({
    super.key,
    required this.error,
    required this.users,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        User? selectedUser = controller.selectedUserForCreateVendor?.value;

        return TasAlertDialogBox(
          icon: UIcons.regularRounded.shield,
          title: error,
          subTitle: '${TrConstants.selectTheUserToMake.tr} Vendor',
          buttonLabel: TrConstants.createVendor.tr,
          onPressed: controller.createVendorForUser,
          isLoading: controller.isCreatingVendor.value,
          backButtonText: TrConstants.cancel.tr,
          showErrorButton: false,
          error: controller.creatingVendorError.value.isEmpty
              ? null
              : controller.creatingVendorError.value,
          onClearError: controller.clearError,
          width: 500,
          body: SizedBox(
            height: 200,
            width: 400,
            child: SingleChildScrollView(
              child: ListView.builder(
                itemCount: users.length,
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: InkWell(
                      onTap: () =>
                          controller.selectUserForCreateVendor(users[0]),
                      borderRadius: 16.allCircularBorderRadius,
                      child: Container(
                        padding: 8.allPadding,
                        constraints: const BoxConstraints(
                          maxWidth: 300,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: 16.allCircularBorderRadius,
                          color: selectedUser == users[0]
                              ? AppColors.primaryColor
                              : null,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ProfilePicture.small(
                              image: users[0].profilePicture,
                              userType: UserType.agent,
                            ),
                            16.hspace,
                            Expanded(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    users[0].name?.fullName ?? '',
                                    style: Get.theme.textTheme.titleMedium,
                                  ),
                                  4.vspace,
                                  if (users[0].email.isNotNullOrEmpty) ...[
                                    Text(users[0].email!),
                                    4.vspace,
                                  ],
                                  if (users[0].contactNumber?.number != null)
                                    Text(
                                        '+${users[0].contactNumber?.countryCode} ${users[0].contactNumber?.number}'),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
