import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/services/domain/entities/service.dart';
import 'package:taxzilla_app/modules/services/presentation/controllers/services_dropdown_controller.dart';

class ServicesDropdown extends GetView<ServicesDropdownController> {
  final String? selectedValue;
  final Function(Service?) onSelected;

  final String? name;
  final bool haveData;

  const ServicesDropdown({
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
        onChanged: (id) async =>
            onSelected(await controller.getServiceFromId(id)),
        items: controller.services.map(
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
