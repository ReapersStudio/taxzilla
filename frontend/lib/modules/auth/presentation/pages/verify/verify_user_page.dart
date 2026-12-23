import 'package:extension_kit/extension_kit.dart' hide ThemeExtension;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:taxzilla_app/modules/auth/presentation/controller/verify_user_controller.dart';
import 'package:taxzilla_app/modules/auth/presentation/widgets/custom_card.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/theme_colors_extension.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/taxzilla_logo.dart';
import 'package:uicons/uicons.dart';

class VerifyUserPage extends GetView<VerifyUserController> {
  const VerifyUserPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Get.theme.colorScheme.surface,
      body: Stack(
        children: [
          /// Background
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(AppAssets.loginGradientBanner),
                  fit: BoxFit.fill,
                  colorFilter: ColorFilter.linearToSrgbGamma(),
                  opacity: 0.2,
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: SingleChildScrollView(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: 720,
                  ),
                  child: Padding(
                    padding: 16.allPadding,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    const TaxzillaTextLogo(
                                      alignment: Alignment.centerLeft,
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Text(
                                          'Next step of your Career',
                                          style: context.textTheme.titleLarge
                                              ?.copyWith(
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        4.vspace,
                                        Text(
                                          'Becomes ease with TAXZILLA',
                                          style: context.textTheme.labelSmall
                                              ?.copyWith(
                                            fontWeight: FontWeight.w300,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: 16.topPadding,
                                child: Image.asset(
                                  AppAssets.signUpHeader,
                                  fit: BoxFit.contain,
                                  height: 144,
                                  width: 144,
                                ),
                              ),
                            ],
                          ),
                        ),
                        16.vspace,
                        Center(
                          child: Obx(
                            () => CustomCard(
                              title: TrConstants.verifyEmail.tr,
                              continueLabel: TrConstants.verify.tr,
                              selectedIndex: 4,
                              count: 4,
                              onContinue: controller.verifyEmail,
                              isLoading:
                                  controller.isSendingVerificationCode.value ||
                                      controller.isVerifyingEmail.value,
                              child: AnimatedSwitcher(
                                duration: 300.milliseconds,
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    16.vspace,
                                    LabeledTextField(
                                      fieldHintText:
                                          TrConstants.enterYourEmail.tr,
                                      isRequired: true,
                                      keyboardType: TextInputType.emailAddress,
                                      labelName: TrConstants.email.tr,
                                      obscureText: false,
                                      prefixIcon: Icon(
                                        UIcons.regularStraight.at,
                                        size: 16,
                                      ),
                                      suffixIcon: controller
                                              .isUpdatingEmail.value
                                          ? const CircularProgressIndicator
                                              .adaptive()
                                          : IconButton(
                                              onPressed: controller.updateEmail,
                                              icon: Icon(
                                                UIcons.regularRounded.disk,
                                                size: 16,
                                              ),
                                            ),
                                      textFieldState:
                                          controller.emailState.value,
                                      textInputAction: TextInputAction.done,
                                    ),
                                    16.vspace,
                                    Row(
                                      children: [
                                        Text(
                                          TrConstants.enterCodeSentTo.tr,
                                          style: context.textTheme.labelMedium
                                              ?.copyWith(
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                        8.hspace,
                                        if (controller.codeDeliveryDetails
                                                ?.value.destination !=
                                            null)
                                          Text(
                                            '${controller.codeDeliveryDetails!.value.destination!} via ${controller.codeDeliveryDetails!.value.deliveryMedium.name}',
                                            style: context.textTheme.labelMedium
                                                ?.copyWith(
                                              fontWeight: FontWeight.w900,
                                            ),
                                          ),
                                        8.hspace,
                                      ],
                                    ),
                                    16.vspace,
                                    PinCodeTextField(
                                      controller:
                                          controller.otpState.value.controller,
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
                                      cursorColor: context.isDarkMode
                                          ? Colors.white
                                          : Colors.black,
                                      pinTheme: PinTheme(
                                        shape: PinCodeFieldShape.box,
                                        borderRadius: 12.circularBorderRadius,
                                        borderWidth: 0,
                                        activeBorderWidth: 0,
                                        inactiveBorderWidth: 0,
                                        errorBorderWidth: 1,
                                        fieldWidth: 48,
                                        fieldHeight: 48,
                                        activeFillColor: Get.theme
                                            .extension<AppThemeColors>()!
                                            .otpPinFillColor,
                                        inactiveFillColor: Get.theme
                                            .extension<AppThemeColors>()!
                                            .otpPinFillColor,
                                        selectedFillColor: Get.theme
                                            .extension<AppThemeColors>()!
                                            .otpPinFillColor,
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
                                    controller.otpState.value.errorText != null
                                        ? Text(
                                            controller
                                                .otpState.value.errorText!,
                                            style: context.textTheme.bodySmall!
                                                .copyWith(
                                              color: Colors.red,
                                            ),
                                          )
                                        : const SizedBox(),
                                    4.vspace,
                                    Align(
                                      alignment: Alignment.centerRight,
                                      child: TextButton(
                                        onPressed: controller
                                            .sendVerificationCodeToEmail,
                                        child: controller
                                                .isSendingVerificationCode.value
                                            ? const SizedBox(
                                                height: 16,
                                                width: 16,
                                                child:
                                                    CircularProgressIndicator(
                                                  color: Colors.white,
                                                ),
                                              )
                                            : Text(
                                                TrConstants.resendCode.tr,
                                                style: context
                                                    .textTheme.labelSmall
                                                    ?.copyWith(
                                                  fontWeight: FontWeight.w900,
                                                  color: AppColors.primaryColor,
                                                ),
                                              ),
                                      ),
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
            ),
          ),
        ],
      ),
    );
  }
}
