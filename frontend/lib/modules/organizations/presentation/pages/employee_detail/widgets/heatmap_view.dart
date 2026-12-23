import 'package:flutter/material.dart';
import 'package:flutter_heatmap_calendar/flutter_heatmap_calendar.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section_title.dart';

class HeatmapView extends StatelessWidget {
  const HeatmapView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SectionTitle(title: 'Heatmap'),
        8.vspace,
        Card(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: HeatMap(
              colorMode: ColorMode.opacity,
              colorsets: {
                1: AppColors.taxzillaPrimaryColor[900]!,
              },
              datasets: {
                DateTime(2024, 5, 6): 3,
                DateTime(2024, 5, 7): 7,
                DateTime(2024, 5, 8): 10,
                DateTime(2024, 5, 9): 13,
                DateTime(2024, 6, 13): 6,
              },
              defaultColor: Get.theme.scaffoldBackgroundColor,
              size: 16,
              scrollable: true,
            ),
          ),
        )
      ],
    );
  }
}
