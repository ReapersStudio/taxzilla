import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/service_textfields.dart';
import 'package:taxzilla_app/modules/services/presentation/controllers/service_controller.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/services/dropdown/services_labeled_dropdown.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/vertical/widgets/verticals_labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';

class CompliantServiceLayout extends GetView<ServiceController> {
  final int index;

  const CompliantServiceLayout({
    super.key,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      ServiceTextfields? serviceTextfield = controller.serviceTextfields.isEmpty
          ? null
          : controller.serviceTextfields[index];

      return controller.isInitializing.value
          ? const Center(
              child: CircularProgressIndicator.adaptive(),
            )
          : serviceTextfield == null
              ? const SizedBox()
              : Column(
                  children: [
                    16.vspace,
                    VerticalsLabeledDropdown(
                      labelName: TrConstants.vertical.tr,
                      hint: TrConstants.selectVertical.tr,
                      dropdownState: serviceTextfield.verticalState,
                      onSelected: (vertical) =>
                          controller.onVerticalChange(vertical, index),
                      onClear: () => controller.removeVertical(index),
                      selectedValue: serviceTextfield.selectedVertical,
                    ),
                    16.vspace,
                    if (serviceTextfield.selectedVertical != null)
                      ServicesLabeledDropdown(
                        labelName: TrConstants.services.tr,
                        hint: TrConstants.selectService.tr,
                        enabled: serviceTextfield.selectedVertical != null,
                        dropdownState: serviceTextfield.serviceState,
                        onSelected: (id) =>
                            controller.onServiceChange(id, index),
                        onClear: () => controller.removeService(index),
                        selectedValue: serviceTextfield.selectedService,
                        vertical: serviceTextfield.selectedVertical!.id,
                      ),
                    16.vspace,
                  ],
                );
    });
  }
}
