import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:taxzilla_app/modules/profile/presentation/controllers/profile_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';

class QrCodeLayout extends GetView<ProfileController> {
  final double? qrSize;
  const QrCodeLayout({
    super.key,
    this.qrSize,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          12.vspace,
          Text(
            TrConstants.downloadAuthenticator.tr,
            textAlign: TextAlign.center,
          ),
          12.vspace,
          Text(
            TrConstants.scanCodeWithApp.tr,
            textAlign: TextAlign.center,
          ),
          12.vspace,
          controller.isSettingUpTotp.value
              ? const CircularProgressIndicator.adaptive()
              : controller.qrCode.value.isEmpty
                  ? const Center(
                      child: Text('No Qr Found'),
                    )
                  : SizedBox(
                      width: qrSize,
                      height: qrSize,
                      child: QrImageView(
                        data: controller.qrCode.value,
                        version: QrVersions.auto,
                        size: qrSize,
                        gapless: false,
                        backgroundColor: Colors.white,
                      ),
                    ),
          8.vspace,
          Text(
            TrConstants.sixDigitCodeGeneratedByApp.tr,
            textAlign: TextAlign.left,
          ),
          12.vspace,
        ],
      ),
    );
  }
}
