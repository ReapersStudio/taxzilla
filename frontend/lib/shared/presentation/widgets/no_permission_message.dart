import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_content_message.dart';

class NoPermissionMessage extends StatelessWidget {
  final String? title;
  final String? message;
  final String? image;
  final bool isSVG;
  final bool showBackButton;

  const NoPermissionMessage({
    super.key,
    this.title,
    this.message,
    this.image, 
    this.isSVG = true,
    this.showBackButton = false,
  });

  @override
  Widget build(BuildContext context) {
    return NoContentMessage(
      title: title ?? 'Sorry!!',
      message: message ?? TrConstants.permissionDeniedMessage.tr,
      image: image ?? AppAssets.locked,
      isSVG: image == null ? false : isSVG,
      showBackButton: showBackButton,
    );
  }
}
