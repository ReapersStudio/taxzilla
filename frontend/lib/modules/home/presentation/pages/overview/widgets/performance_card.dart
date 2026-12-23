import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/widgets/card/hoverable_card.dart';

class PerformanceCard extends StatelessWidget {
  final String title;
  final String value;
  final Color? color;
  const PerformanceCard({
    super.key,
    required this.title,
    required this.value,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: AspectRatio(
        aspectRatio: AppSizes.goldenAspectRatio,
        child: HoverableCard(
          child: Padding(
            padding: context.s.allPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  value,
                  style: Get.textTheme.headlineMedium
                      ?.copyWith(fontWeight: FontWeight.bold, color: color),
                ),
                Text(
                  title,
                  style: Get.textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Get.theme.disabledColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
