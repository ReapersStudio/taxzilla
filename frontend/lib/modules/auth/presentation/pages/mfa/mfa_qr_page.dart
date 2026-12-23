import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:taxzilla_app/modules/auth/presentation/controller/sign_in_controller.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';

class MFAQRPage extends GetView<SignInController> {
  const MFAQRPage({super.key});

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Get.theme;
    bool isDarkTheme = context.isDarkMode;
    final TextEditingController mfaCodeController = TextEditingController();
    final Future<String> qrCode = controller.mfaQrCodeGenerate();

    return Material(
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          return Container(
            constraints: const BoxConstraints(
              maxWidth: 10,
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: 50,
            ),
            child: Center(
              child: SingleChildScrollView(
                child: SizedBox(
                  width: constraints.maxWidth < 799
                      ? MediaQuery.sizeOf(context).width
                      : MediaQuery.sizeOf(context).width / 2,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Text(
                        TrConstants.multiFactorAuthentication.tr,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.headlineSmall,
                      ),
                      12.vspace,
                      Text(
                        TrConstants.downloadAuthenticator.tr,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyLarge,
                      ),
                      12.vspace,
                      Text(
                        TrConstants.scanCodeWithApp.tr,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyLarge,
                      ),
                      12.vspace,
                      Center(
                        child: FutureBuilder<String>(
                          future: qrCode,
                          builder: (BuildContext context,
                              AsyncSnapshot<String> snapshot) {
                            if (snapshot.connectionState ==
                                ConnectionState.waiting) {
                              return const CircularProgressIndicator.adaptive();
                            } else {
                              if (snapshot.error != null) {
                                return const Center(
                                  child: CircularProgressIndicator.adaptive(),
                                );
                              } else {
                                if (snapshot.data == null ||
                                    snapshot.data.isEmpty) {
                                  return const Center(
                                    child: Text('No Qr Found'),
                                  );
                                }

                                return QrImageView(
                                  data: snapshot.data!,
                                  version: QrVersions.auto,
                                  size: 220,
                                  gapless: false,
                                  backgroundColor: Colors.white,
                                );
                              }
                            }
                          },
                        ),
                      ),
                      20.vspace,
                      Text(
                        TrConstants.sixDigitCodeGeneratedByApp.tr,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyLarge,
                      ),
                      16.vspace,
                      Obx(
                        () => PinCodeTextField(
                          controller: controller.totpCodeState.value.controller,
                          autoDisposeControllers: false,
                          showCursor: false,
                          appContext: context,
                          length: 6,
                          keyboardType: TextInputType.number,
                          inputFormatters: <TextInputFormatter>[
                            FilteringTextInputFormatter.digitsOnly
                          ],
                          pinTheme: PinTheme(
                            shape: PinCodeFieldShape.box,
                            borderRadius: BorderRadius.circular(5),
                            fieldHeight: 50,
                            fieldWidth: 40,
                            activeFillColor: Colors.white,
                            activeColor: AppColors.primaryColor,
                            selectedColor: AppColors.secondaryColor,
                            inactiveColor:
                                isDarkTheme ? Colors.white : Colors.black,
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
                        ),
                      ),
                      8.vspace,
                      Obx(
                        () => controller.totpCodeState.value.errorText != null
                            ? Text(
                                controller.totpCodeState.value.errorText!,
                                style: theme.textTheme.bodySmall!.copyWith(
                                  color: Colors.red,
                                ),
                              )
                            : const SizedBox(),
                      ),
                      12.vspace,
                      PrimaryButton(
                        onPressed: () async {
                          controller.verifyTOTPCode(mfaCodeController.text);
                        },
                        label: TrConstants.verifyCode.tr,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
