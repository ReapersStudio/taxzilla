import 'package:extension_kit/extension_kit.dart' hide ThemeExtension;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/presentation/controller/forgot_password_controller.dart';
import 'package:taxzilla_app/modules/auth/presentation/widgets/auth_title.dart';
import 'package:taxzilla_app/modules/auth/presentation/widgets/auth_header.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_routes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/phone_number_text_field.dart';
import 'package:uicons/uicons.dart';

class ForgotPasswordFormPage extends GetView<ForgotPasswordController> {
  const ForgotPasswordFormPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.isMobile
          ? Get.theme.scaffoldBackgroundColor
          : Get.theme.colorScheme.surface,
      body: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const AuthHeader(),
            16.vspace,
            Padding(
              padding: context.l.allPadding,
              child: Obx(
                () => controller.isInitializing.value
                    ? const Center(child: CircularProgressIndicator.adaptive())
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          AuthTitle(
                            title: TrConstants.forgotPassword.tr,
                            selectedIndex: 0,
                            showBackButton: true,
                            count: 2,
                            onBack: Get.back,
                          ),
                          20.vspace,
                          LabeledTextField(
                            autofillHints: const [AutofillHints.username],
                            fieldHintText: 'Eg. example@gmail.com',
                            keyboardType: TextInputType.emailAddress,
                            labelName: TrConstants.email.tr,
                            prefixIcon: Icon(
                              UIcons.regularStraight.at,
                              size: 16,
                            ),
                            obscureText: false,
                            onChanged: controller.onEmailChange,
                            textFieldState: controller.userNameState.value,
                            textInputAction: TextInputAction.next,
                          ),
                          16.vspace,
                          const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Expanded(
                                child: Divider(
                                  indent: 48,
                                  endIndent: 12,
                                ),
                              ),
                              Text('or'),
                              Expanded(
                                child: Divider(
                                  indent: 12,
                                  endIndent: 48,
                                ),
                              ),
                            ],
                          ),
                          16.vspace,
                          PhoneNumberTextField(
                            initialSelection: controller.countryCodeState.text,
                            mobileNumberState:
                                controller.mobileNumberState.value,
                            countryCodeState: controller.countryCodeState.value,
                            textInputAction: TextInputAction.done,
                            onFieldSubmitted: (_) =>
                                controller.onForgotPassword,
                            onSelected: controller.onCountryCodeChange,
                            hintText: TrConstants.enterYourPhoneNumber.tr,
                          ),
                          16.vspace,
                          PrimaryButton(
                            onPressed: controller.onForgotPassword,
                            isLoading:
                                controller.isForgotPasswordProcessing.value,
                            label: TrConstants.sendOtp.tr,
                            width: context.width,
                          ),
                        ],
                      ),
              ),
            ),
            Align(
              alignment: Alignment.center,
              child: TextButton(
                onPressed: () => Get.toNamed(AppRoutes.login),
                child: Text(
                  TrConstants.login.tr,
                  style: context.textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.w900,
                    color: AppColors.primaryColor,
                  ),
                ),
              ),
            ),
            24.vspace,
          ],
        ),
      ),
    );
  }
}
