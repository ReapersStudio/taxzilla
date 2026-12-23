import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/presentation/controller/signup_controller.dart';
import 'package:taxzilla_app/modules/auth/presentation/widgets/auth_header.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/phone_number_text_field.dart';

class SignupPage extends GetView<SignupController> {
  const SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    final Color backgroundColor = context.isMobile
        ? Get.theme.scaffoldBackgroundColor
        : Get.theme.colorScheme.surface;
    final Color panelColor = Get.theme.colorScheme.surface.withValues(
      alpha: Get.isDarkMode ? 0.96 : 0.99,
    );

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final bool isDesktopLayout =
                constraints.maxWidth >= AppSizes.desktopWidth;
            final bool stackNameFields = constraints.maxWidth < 760;
            final double contentMaxWidth = isDesktopLayout ? 1120 : 820;

            final Widget nameFields = Obx(
              () => stackNameFields
                  ? Column(
                      children: [
                        LabeledTextField(
                          labelName: 'First Name',
                          isRequired: true,
                          textFieldState: controller.firstNameState.value,
                          fieldHintText: 'John',
                          autofillHints: const [AutofillHints.givenName],
                        ),
                        16.vspace,
                        LabeledTextField(
                          labelName: 'Last Name',
                          isRequired: true,
                          textFieldState: controller.lastNameState.value,
                          fieldHintText: 'Doe',
                          autofillHints: const [AutofillHints.familyName],
                        ),
                      ],
                    )
                  : Row(
                      children: [
                        Expanded(
                          child: LabeledTextField(
                            labelName: 'First Name',
                            isRequired: true,
                            textFieldState: controller.firstNameState.value,
                            fieldHintText: 'John',
                            autofillHints: const [AutofillHints.givenName],
                          ),
                        ),
                        16.hspace,
                        Expanded(
                          child: LabeledTextField(
                            labelName: 'Last Name',
                            isRequired: true,
                            textFieldState: controller.lastNameState.value,
                            fieldHintText: 'Doe',
                            autofillHints: const [AutofillHints.familyName],
                          ),
                        ),
                      ],
                    ),
            );

            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: isDesktopLayout ? 24 : 16,
                vertical: isDesktopLayout ? 24 : 16,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: contentMaxWidth),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const AuthHeader(
                        illustrationAsset: AppAssets.signUpHeader,
                        padding: EdgeInsets.zero,
                      ),
                      24.vspace,
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: panelColor,
                          borderRadius: 24.circularBorderRadius,
                          border: Border.all(
                            color: Colors.white.withValues(
                              alpha: Get.isDarkMode ? 0.06 : 0.20,
                            ),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(
                                alpha: Get.isDarkMode ? 0.16 : 0.05,
                              ),
                              blurRadius: 18,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: isDesktopLayout ? 32 : 20,
                            vertical: isDesktopLayout ? 30 : 24,
                          ),
                          child: AutofillGroup(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Create an Account',
                                  style: Get.textTheme.headlineMedium?.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                8.vspace,
                                Text(
                                  'Join Taxzilla today!',
                                  style: Get.textTheme.bodyMedium?.copyWith(
                                    color: Get.textTheme.bodyMedium?.color
                                        ?.withValues(alpha: 0.78),
                                    height: 1.5,
                                  ),
                                ),
                                28.vspace,
                                nameFields,
                                16.vspace,
                                Obx(
                                  () => LabeledTextField(
                                    labelName: 'Email',
                                    isRequired: true,
                                    textFieldState: controller.emailState.value,
                                    fieldHintText: 'john.doe@example.com',
                                    keyboardType: TextInputType.emailAddress,
                                    autofillHints: const [AutofillHints.email],
                                  ),
                                ),
                                16.vspace,
                                Obx(
                                  () => PhoneNumberTextField(
                                    isRequired: true,
                                    countryCodeState:
                                        controller.countryCodeState.value,
                                    mobileNumberState:
                                        controller.phoneNumberState.value,
                                  ),
                                ),
                                16.vspace,
                                GestureDetector(
                                  onTap: () => controller.selectDate(context),
                                  child: AbsorbPointer(
                                    child: Obx(
                                      () => LabeledTextField(
                                        labelName: 'Date of Birth',
                                        isRequired: true,
                                        textFieldState: controller.dobState.value,
                                        fieldHintText: 'YYYY-MM-DD',
                                        suffixIcon: const Icon(
                                          Icons.calendar_today,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                16.vspace,
                                LabeledDropdown(
                                  hint: 'User Type',
                                  labelName: 'User Type',
                                  isRequired: true,
                                  items: controller.userTypeItems,
                                  dropDownState:
                                      controller.userTypeDropdownState.value,
                                  onChanged: controller.onUserTypeChanged,
                                ),
                                16.vspace,
                                Obx(
                                  () => LabeledTextField(
                                    labelName: 'Password',
                                    isRequired: true,
                                    textFieldState:
                                        controller.passwordState.value,
                                    fieldHintText: 'Enter secure password',
                                    obscureText:
                                        controller.obscurePassword.value,
                                    autofillHints: const [
                                      AutofillHints.newPassword,
                                    ],
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        controller.obscurePassword.value
                                            ? Icons.visibility_off
                                            : Icons.visibility,
                                      ),
                                      onPressed:
                                          controller.togglePasswordVisibility,
                                    ),
                                  ),
                                ),
                                10.vspace,
                                Text(
                                  'Use 8+ characters with uppercase, lowercase, number, and special character.',
                                  style: Get.textTheme.bodySmall?.copyWith(
                                    color: Get.textTheme.bodySmall?.color
                                        ?.withValues(alpha: 0.72),
                                    height: 1.45,
                                  ),
                                ),
                                28.vspace,
                                Obx(
                                  () => PrimaryButton(
                                    label: 'Sign Up',
                                    width: double.infinity,
                                    isLoading: controller.isRegistering.value,
                                    onPressed: controller.register,
                                  ),
                                ),
                                16.vspace,
                                Center(
                                  child: TextButton(
                                    onPressed: () => Get.back(),
                                    child: const Text(
                                      'Already have an account? Login',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      24.vspace,
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
