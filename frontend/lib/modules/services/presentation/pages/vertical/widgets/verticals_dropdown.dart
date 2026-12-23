import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/services/domain/entities/vertical.dart';
import 'package:taxzilla_app/modules/services/presentation/controllers/verticals_dropdown_controller.dart';

class VerticalsDropdown extends GetView<VerticalsDropdownController> {
  final String? selectedValue;
  final Function(Vertical?) onSelected;

  final String? name;
  final bool haveData;

  const VerticalsDropdown({
    super.key,
    required this.onSelected,
    this.selectedValue,
    this.name,
    this.haveData = false,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => DropdownButton(
        value: selectedValue,
        menuMaxHeight: 300,
        icon: const SizedBox(),
        underline: const SizedBox(),
        dropdownColor: Get.theme.cardColor,
        hint: Padding(
          padding: 8.allPadding,
          child: Text(
            haveData ? '$name not found' : '--',
            style: !haveData
                ? null
                : Get.textTheme.bodySmall
                    ?.copyWith(color: Get.theme.colorScheme.error),
          ),
        ),
        onChanged: (id) => onSelected(controller.getVerticalFromId(id)),
        items: controller.verticals.map(
          (item) {
            return DropdownMenuItem(
              value: item.id,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  item.name ?? '',
                  overflow: TextOverflow.ellipsis,
                  style: Get.textTheme.bodySmall,
                ),
              ),
            );
          },
        ).toList(),
      ),
    );
  }
}
