import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/shared/domain/entities/user.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/existing_users_card.dart';

class ExistingUsersDialog extends StatelessWidget {
  final String error;
  final List<User> users;
  final Function() onClose;

  const ExistingUsersDialog({
    super.key,
    required this.error,
    required this.users,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: ExistingUsersCard(
        error: error,
        message: TrConstants.alreadyUsedToVerify.tr,
        users: users,
        closeDialog: onClose,
      ),
      actions: [
        PrimaryButton(label: 'Close', onPressed: onClose),
       
      ],
    );
  }
}
