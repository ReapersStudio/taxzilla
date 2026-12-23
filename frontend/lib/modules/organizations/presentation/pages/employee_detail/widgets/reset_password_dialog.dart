import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/employee_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/tas_alert_dialog_box.dart';
import 'package:uicons/uicons.dart';

class ResetPasswordDialog extends GetView<EmployeeController> {
  const ResetPasswordDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingEmployee.value
          ? const Center(child: CircularProgressIndicator.adaptive())
          : TasAlertDialogBox(
              icon: UIcons.regularRounded.key,
              title: 'Reset Password',
              subTitle: 'Please enter new password to reset',
              buttonLabel: 'Change Password',
              onPressed: controller.resetPassword,
              isLoading: controller.isDeactivatingEmployee.value,
              backButtonText: TrConstants.cancel.tr,
              showErrorButton: false,
              body: Padding(
                padding: 12.verticalPadding,
                child: LabeledTextField(
                  fieldHintText: 'Enter Strong Password',
                  isRequired: true,
                  labelName: TrConstants.password.tr,
                  maxLines: 1,
                  textFieldState: controller.resetPasswordState.value,
                  onFieldSubmitted: (_) => controller.resetPassword(),
                ),
              ),
            ),
    );
  }
}
