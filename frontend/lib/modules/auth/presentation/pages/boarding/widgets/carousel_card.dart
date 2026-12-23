import 'package:flutter/material.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';

class CarouselCard extends StatelessWidget {
  final bool isGetStartedVisible;

  const CarouselCard({
    super.key,
    required this.isGetStartedVisible,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
            child:
                Image.asset(AppAssets.loginGradientBanner, fit: BoxFit.cover)),
      ],
    );
  }
}
