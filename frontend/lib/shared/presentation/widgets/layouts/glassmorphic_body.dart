import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mesh_gradient/mesh_gradient.dart';

class GlassmorphicBody extends StatelessWidget {
  final Widget child;

  const GlassmorphicBody({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 10),
            child: AnimatedMeshGradient(
              colors: [
                Colors.purple.withOpacity(0.1),
                Colors.blue.withOpacity(0.1),
                Colors.green.withOpacity(0.1),
                Get.theme.scaffoldBackgroundColor,
              ],
              options: AnimatedMeshGradientOptions(),
            ),
          ),
        ),
        Positioned.fill(
          child: Container(
            color: Get.theme.scaffoldBackgroundColor
                .withOpacity(Get.isDarkMode ? 0.95 : 0.90),
          ),
        ),
        Positioned.fill(child: child),
      ],
    );
  }
}
