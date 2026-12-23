import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';

import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

import 'package:flutter/services.dart' show rootBundle;

class DownloadFile {
  final Dio _dio = Get.find();

  String extractFilename(String url) {
    final parts = url.split('?');
    final filenameWithPath = parts[0];
    return filenameWithPath.split('/').last;
  }

  void download(String url, String fileName) async {
    try {
      final Uint8List bytes = await networkImageToUint8List(url);
      await saveFile(bytes, fileName);
    } on Exception catch (e) {
      return Get.context
          ?.showError('${TrConstants.downloadFailed.tr}: ${e.toString()}');
    }
  }

  // New method to download an asset file
  Future<void> downloadAssetFile(String assetPath, String fileName) async {
    try {
      // Load the asset file as bytes
      final ByteData byteData = await rootBundle.load(assetPath);
      final Uint8List bytes = byteData.buffer.asUint8List();

      await saveFile(bytes, fileName);

      return Get.context
          ?.showSuccess('$fileName ${TrConstants.downloadedSuccessfully.tr}');
    } on Exception catch (e) {
      return Get.context
          ?.showError('${TrConstants.downloadFailed.tr}: ${e.toString()}');
    }
  }

  Future<void> saveFile(Uint8List bytes, String fileName) async {
    try {
      // below Android 12
      PermissionStatus storageStatus = await Permission.storage.status;

      // above Android 13
      PermissionStatus manageStorageStatus =
          await Permission.manageExternalStorage.status;

      if (!storageStatus.isGranted) {
        storageStatus = await Permission.storage.request();
      }

      if (!storageStatus.isGranted && !manageStorageStatus.isGranted) {
        manageStorageStatus = await Permission.manageExternalStorage.request();
      }

      if (!storageStatus.isGranted && !manageStorageStatus.isGranted) {
        return Get.context
            ?.showError(TrConstants.needStorageAccessToDownload.tr);
      }

      String path = '/storage/emulated/0/Download/';

      if (Platform.isIOS) {
        final Directory? directory = await getDownloadsDirectory();
        path = '${directory?.path}/$fileName';
      }

      final File file = await createFile(path, fileName);
      await file.create(recursive: true);
      await file.writeAsBytes(bytes);

      return Get.context
          ?.showSuccess('$fileName ${TrConstants.downloadedSuccessfully.tr}');
    } on Exception catch (e) {
      return Get.context
          ?.showError('${TrConstants.downloadFailed.tr}: ${e.toString()}');
    }
  }

  Future<Uint8List> networkImageToUint8List(String imageUrl) async {
    final response = await _dio.get(imageUrl,
        options: Options(responseType: ResponseType.bytes));

    return response.data as Uint8List;
  }
}

Future<File> createFile(String path, String name) async {
  final File file = File('$path$name');
  final bool isExist = await file.exists();
  if (isExist) {
    return createFile(generatePath(path, name), name);
  }
  return file;
}

String generatePath(String path, String name) {
  return '$path${DateTime.now().millisecondsSinceEpoch}_${math.Random().nextInt(200)}_$name';
}
