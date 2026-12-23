import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/services/domain/resources/recur_period_enum.dart';
import 'package:taxzilla_app/modules/services/domain/resources/recur_period_type.dart';
import 'package:taxzilla_app/modules/services/presentation/controllers/service_controller.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section.dart';

class RecurPeriodCard extends GetView<ServiceController> {
  const RecurPeriodCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        RecurPeriodEnum? selectedRecurPeriod =
            controller.selectedRecurPeriod?.value;
        RecurPeriodType? selectedRecurPeriodType =
            controller.selectedRecurPeriodType?.value;

        return controller.isFetchingService.value
            ? const Center(
                child: CircularProgressIndicator.adaptive(),
              )
            : Section(
                title: TrConstants.recurPeriod.tr,
                children: [
                  LabeledDropdown(
                    labelName: TrConstants.recurPeriodType.tr,
                    dropDownState: controller.recurPeriodTypeState.value,
                    hint: TrConstants.selectRecurPeriodType.tr,
                    enableSearch: false,
                    requestFocusOnTap: false,
                    selectedValue: selectedRecurPeriodType == null
                        ? null
                        : LabeledDropdownValue(
                            id: selectedRecurPeriodType.id,
                            name: selectedRecurPeriodType.name,
                          ),
                    items: RecurPeriodType.values
                        .map(
                            (e) => LabeledDropdownValue(id: e.id, name: e.name))
                        .toList(),
                    onSelected: controller.onSelectRecurPeriodType,
                  ),
                  16.vspace,
                  LabeledDropdown(
                    labelName: TrConstants.recurPeriod.tr,
                    dropDownState: controller.recurPeriodState.value,
                    hint: TrConstants.selectRecurPeriod.tr,
                    enableSearch: false,
                    requestFocusOnTap: false,
                    selectedValue: selectedRecurPeriod == null
                        ? null
                        : LabeledDropdownValue(
                            id: selectedRecurPeriod.id,
                            name: selectedRecurPeriod.name,
                          ),
                    items: RecurPeriodEnum.values
                        .map(
                            (e) => LabeledDropdownValue(id: e.id, name: e.name))
                        .toList(),
                    onSelected: controller.onSelectRecurPeriod,
                  ),
                  16.vspace,
                ],
              );
      },
    );
  }
}
