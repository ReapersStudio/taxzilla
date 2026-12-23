import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/domain/resources/reason_type.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/reasons_controller.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/reasons/reason_section.dart';

class ReasonsList extends GetView<ReasonsController> {
  const ReasonsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingReasons.value
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : MasonryGridView.count(
              shrinkWrap: true,
              itemCount: ReasonType.values.length,
              crossAxisCount: context.isDesktop ? 2 : 1,
              mainAxisSpacing: 8,
              crossAxisSpacing: context.l.toDouble(),
              padding: 16.allPadding,
              itemBuilder: (BuildContext context, int index) {
                return ReasonSection(
                  reasonType: ReasonType.values[index],
                );
              },
            ),
    );
  }
}
