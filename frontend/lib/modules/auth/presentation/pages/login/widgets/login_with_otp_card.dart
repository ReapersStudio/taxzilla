import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/presentation/controller/sign_in_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/phone_number_text_field.dart';
import 'package:uicons/uicons.dart';

class LoginWithOtpCard extends GetView<SignInController> {
  const LoginWithOtpCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isInitializing.value
          ? const Center(child: CircularProgressIndicator())
          : Container(
              constraints: const BoxConstraints(maxWidth: 600),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  16.vspace,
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
                    mobileNumberState: controller.mobileNumberState.value,
                    countryCodeState: controller.countryCodeState.value,
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) => controller.loginWithOTP,
                    onSelected: controller.onCountryCodeChange,
                    hintText: TrConstants.enterYourPhoneNumber.tr,
                  ),
                  16.vspace,
                  PrimaryButton(
                    onPressed: controller.loginWithOTP,
                    isLoading: controller.isLoggingInWithOtp.value,
                    label: TrConstants.sendOtp.tr,
                    width: context.width,
                  ),
                ],
              ),
            ),
    );
  }
}
