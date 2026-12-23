import 'package:extension_kit/extension_kit.dart' hide ThemeExtension;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:taxzilla_app/modules/auth/presentation/controller/sign_in_controller.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/theme_colors_extension.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:uicons/uicons.dart';

class LoginWithOtpConfirmCard extends GetView<SignInController> {
  const LoginWithOtpConfirmCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        constraints: const BoxConstraints(
          maxWidth: 600,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              TrConstants.enterCodeSentTo.tr,
              style: context.textTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.w400,
              ),
            ),
            8.vspace,
            Wrap(
              children: [
                if (controller.destinationPhone.isNotEmpty) ...[
                  Text(
                    controller.destinationPhone.value,
                    style: context.textTheme.labelMedium
                        ?.copyWith(fontWeight: FontWeight.w900),
                  ),
                  4.hspace,
                ],
                if (controller.destinationPhone.isNotEmpty &&
                    controller.destinationMail.isNotEmpty) ...[
                  Text(
                    'or',
                    style: context.textTheme.labelMedium,
                  ),
                  4.hspace,
                ],
                if (controller.destinationMail.isNotEmpty) ...[
                  Text(
                    controller.destinationMail.value,
                    style: context.textTheme.labelMedium
                        ?.copyWith(fontWeight: FontWeight.w900),
                  ),
                  4.hspace,
                ],
                InkWell(
                  onTap: controller.loginWithOtp,
                  child: Icon(
                    UIcons.regularStraight.pencil,
                    size: context.textTheme.labelSmall
                        ?.copyWith(
                          fontWeight: FontWeight.w900,
                        )
                        .fontSize,
                  ),
                ),
              ],
            ),
            context.l.vspace,
            PinCodeTextField(
              controller: controller.otpCodeState.value.controller,
              autoDisposeControllers: false,
              showCursor: true,
              appContext: context,
              length: 6,
              enableActiveFill: true,
              keyboardType: TextInputType.number,
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.digitsOnly
              ],
              backgroundColor: Colors.transparent,
              textInputAction: TextInputAction.done,
              cursorColor: context.isDarkMode ? Colors.white : Colors.black,
              pinTheme: PinTheme(
                shape: PinCodeFieldShape.box,
                borderRadius: BorderRadius.circular(12),
                borderWidth: 0,
                activeBorderWidth: 0,
                inactiveBorderWidth: 0,
                errorBorderWidth: 1,
                fieldWidth: 48,
                fieldHeight: 48,
                activeFillColor:
                    Get.theme.extension<AppThemeColors>()!.otpPinFillColor,
                inactiveFillColor:
                    Get.theme.extension<AppThemeColors>()!.otpPinFillColor,
                selectedFillColor:
                    Get.theme.extension<AppThemeColors>()!.otpPinFillColor,
                activeColor: Colors.transparent,
                selectedColor: Colors.transparent,
                inactiveColor: Colors.transparent,
              ),
              boxShadows: const <BoxShadow>[
                BoxShadow(
                  offset: Offset(0, 1),
                  color: Colors.black12,
                  blurRadius: 10,
                ),
              ],
              beforeTextPaste: (String? text) {
                return true;
              },
            ),
            4.vspace,
            controller.otpCodeState.value.errorText != null
                ? Text(
                    controller.otpCodeState.value.errorText!,
                    style: context.textTheme.bodySmall!.copyWith(
                      color: Colors.red,
                    ),
                  )
                : const SizedBox(),
            4.vspace,
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: controller.loginWithOTP,
                child: controller.isLoggingInWithOtp.value
                    ? const SizedBox(
                        height: 16,
                        width: 16,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                        ),
                      )
                    : Text(
                        TrConstants.resendCode.tr,
                        style: context.textTheme.labelSmall?.copyWith(
                          fontWeight: FontWeight.w900,
                          color: AppColors.primaryColor,
                        ),
                      ),
              ),
            ),
            context.xl.vspace,
            SizedBox(
              width: context.width,
              child: PrimaryButton(
                onPressed: () => controller.verifyCode(isFromMFA: false),
                isLoading: controller.isVerifyingOTP.value,
                label: TrConstants.verifyOtp.tr,
              ),
            ),
            context.xs.vspace,
            Align(
              alignment: Alignment.center,
              child: TextButton(
                onPressed: controller.loginWithPassword,
                child: Text(
                  TrConstants.loginWithPassword.tr,
                  style: context.textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.w900,
                    color: AppColors.primaryColor,
                  ),
                ),
              ),
            ),
            context.s.vspace,
          ],
        ),
      ),
    );
  }
}
