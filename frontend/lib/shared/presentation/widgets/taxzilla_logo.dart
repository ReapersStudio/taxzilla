import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';

class TaxzillaTextLogo extends StatelessWidget {
  final Alignment alignment;

  const TaxzillaTextLogo({
    super.key,
    this.alignment = Alignment.center,
  });

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 240, maxHeight: 48),
      child: SvgPicture.asset(
        Get.isDarkMode ? AppAssets.textLogoDark : AppAssets.textLogoLight,
        alignment: alignment,
        fit: BoxFit.contain,
      ),
    );
  }
}
