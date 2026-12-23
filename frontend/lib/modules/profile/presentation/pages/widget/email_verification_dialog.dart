import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:extension_kit/extension_kit.dart' hide ThemeExtension;
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:taxzilla_app/modules/profile/presentation/controllers/profile_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:uicons/uicons.dart';

class EmailVerificationDialog extends GetView<ProfileController> {
  const EmailVerificationDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => AlertDialog(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Verify Email',
              style: context.theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            IconButton(
              onPressed: Get.back,
              icon: Icon(
                UIcons.regularRounded.cross,
                size: 16,
              ),
            ),
          ],
        ),
        content: Container(
          constraints: const BoxConstraints(
            minWidth: 300,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              16.vspace,
              Icon(
                UIcons.regularRounded.mailbox,
                size: 48,
              ),
              24.vspace,
              Text(
                '${TrConstants.enterCodeSentTo.tr} ${controller.codeDeliveryDetails?.value.destination}',
                textAlign: TextAlign.center,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: Get.theme.textTheme.bodyMedium,
              ),
              16.vspace,
              PinCodeTextField(
                controller: controller.otpState.value.controller,
                autoDisposeControllers: false,
                backgroundColor: Colors.transparent,
                showCursor: false,
                appContext: context,
                length: 6,
                keyboardType: TextInputType.number,
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter.digitsOnly
                ],
                pinTheme: PinTheme(
                  shape: PinCodeFieldShape.box,
                  borderRadius: 8.allCircularBorderRadius,
                  fieldHeight: 48,
                  fieldWidth: 40,
                  activeFillColor: Get.theme.colorScheme.onPrimary,
                  activeColor: Get.theme.colorScheme.primaryContainer,
                  selectedColor: Get.theme.colorScheme.primary,
                  inactiveColor: Get.theme.disabledColor,
                ),
                boxShadows: const <BoxShadow>[
                  BoxShadow(
                    offset: Offset(0, 1),
                    color: Colors.black12,
                    blurRadius: 10,
                  ),
                ],
                beforeTextPaste: (String? text) {
                  debugPrint('Allowing to paste $text');
                  return true;
                },
                onChanged: controller.onOtpChange,
              ),
              8.vspace,
              controller.otpState.value.errorText != null
                  ? Text(
                      controller.otpState.value.errorText!,
                      style: Get.theme.textTheme.bodySmall!.copyWith(
                        color: Colors.red,
                      ),
                    )
                  : const SizedBox(),
              12.vspace,
              PrimaryButton.small(
                label: TrConstants.verifyCode.tr,
                isLoading: controller.isVerifyingEmail.value,
                onPressed: controller.showVerifyEmail.value
                    ? controller.verifyEmail
                    : null,
              )
            ],
          ),
        ),
      ),
    );
  }
}
