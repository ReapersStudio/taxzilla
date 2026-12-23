import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:taxzilla_app/modules/profile/presentation/controllers/profile_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/theme_colors_extension.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';

class GenerateOtp extends GetView<ProfileController> {
  const GenerateOtp({super.key});

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Get.theme;

    return Obx(
      () => Column(
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // 16.vspace,
          PinCodeTextField(
            autoFocus: true,
            controller: controller.totpCodeState.value.controller,
            autoDisposeControllers: false,
            showCursor: false,
            appContext: context,
            length: 6,
            keyboardType: TextInputType.number,
            inputFormatters: <TextInputFormatter>[
              FilteringTextInputFormatter.digitsOnly
            ],
            backgroundColor: Colors.transparent,
            textInputAction: TextInputAction.done,
            cursorColor: Get.theme.extension<AppThemeColors>()!.contraryColor,
            pinTheme: PinTheme(
              shape: PinCodeFieldShape.box,
              borderRadius: BorderRadius.circular(12),
              borderWidth: 0,
              activeBorderWidth: 0,
              inactiveBorderWidth: 0,
              errorBorderWidth: 1,
              fieldWidth: context.isDesktop ? 48 : 36,
              fieldHeight: context.isDesktop ? 48 : 36,
              activeFillColor:
                  Get.theme.extension<AppThemeColors>()!.otpPinFillColor,
              inactiveFillColor:
                  Get.theme.extension<AppThemeColors>()!.otpPinFillColor,
              selectedFillColor:
                  Get.theme.extension<AppThemeColors>()!.otpPinFillColor,
              activeColor: Get.theme.colorScheme.primary,
              selectedColor: Get.theme.colorScheme.primary,
              inactiveColor: Get.theme.colorScheme.primary,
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
            onChanged: controller.onTotpChange,
          ),
          8.vspace,
          controller.totpCodeState.value.errorText != null
              ? Text(
                  controller.totpCodeState.value.errorText!,
                  style: theme.textTheme.bodySmall!.copyWith(
                    color: Colors.red,
                  ),
                )
              : const SizedBox(),
          12.vspace,
          PrimaryButton(
            onPressed: controller.showVerify.value ? controller.onVerify : null,
            isLoading: controller.isVerifying.value,
            label: TrConstants.verifyCode.tr,
          ),
        ],
      ),
    );
  }
}
