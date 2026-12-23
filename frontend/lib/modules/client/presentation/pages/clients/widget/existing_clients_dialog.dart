import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/presentation/controller/create_client_controller.dart';
import 'package:taxzilla_app/shared/domain/entities/user.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/secondary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/existing_users_card.dart';

class ExistingClientsDialog extends GetView<CreateClientController> {
  final String error;
  final List<User> users;

  const ExistingClientsDialog({
    super.key,
    required this.error,
    required this.users,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        User? selectedUser = controller.selectedUserForCreateClient?.value;

        return AlertDialog(
          content: ExistingUsersCard(
            error: error,
            message: '${TrConstants.selectTheUserToMake.tr} Client',
            users: users,
            selectedUser: selectedUser,
            closeDialog: controller.closeDialog,
            onSelectUser: controller.selectUserForCreateClient,
          ),
          actions: [
            SecondaryButton(
                label: TrConstants.cancel.tr,
                onPressed: controller.closeDialog),
            if (selectedUser != null)
              PrimaryButton(
                onPressed: controller.createClientForUser,
                isLoading: controller.isCreatingClient.value,
                label: selectedUser.isClient == true
                    ? TrConstants.createAccount.tr
                    : TrConstants.createClient.tr,
              ),
          ],
        );
      },
    );
  }
}
