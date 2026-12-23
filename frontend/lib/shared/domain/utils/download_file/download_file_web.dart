import 'dart:html' as html;

import 'package:get/get.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';
import 'dart:typed_data';
import 'package:flutter/services.dart' show rootBundle;

class DownloadFile {
  void download(String url, String fileName) {
    try {
      // For web download from URL
      html.AnchorElement anchorElement = html.AnchorElement(href: url);
      anchorElement.download = url;
      anchorElement.click();
      return Get.context
          ?.showSuccess('$fileName ${TrConstants.downloadedSuccessfully.tr}');
    } on Exception catch (e) {
      return Get.context
          ?.showError('${TrConstants.downloadFailed.tr}: ${e.toString()}');
    }
  }

  // New method to download an asset file for web
  Future<void> downloadAssetFile(String assetPath, String fileName) async {
    try {
      // Load asset file as bytes
      final ByteData byteData = await rootBundle.load(assetPath);
      final Uint8List bytes = byteData.buffer.asUint8List();

      // Create a blob from the bytes
      final blob = html.Blob([bytes]);
      final url = html.Url.createObjectUrlFromBlob(blob);

      // Trigger download in the browser
      html.AnchorElement(href: url)
        ..setAttribute('download', fileName)
        ..click();

      // Revoke the object URL to free resources
      html.Url.revokeObjectUrl(url);

      return Get.context
          ?.showSuccess('$fileName ${TrConstants.downloadedSuccessfully.tr}');
    } on Exception catch (e) {
      return Get.context
          ?.showError('${TrConstants.downloadFailed.tr}: ${e.toString()}');
    }
  }
}
