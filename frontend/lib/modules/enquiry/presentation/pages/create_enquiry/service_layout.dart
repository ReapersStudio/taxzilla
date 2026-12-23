import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/service_textfields.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/controller/create_enquiry_controller.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/services/dropdown/services_labeled_dropdown.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/vertical/widgets/verticals_labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:uicons/uicons.dart';

class ServiceLayout extends GetView<CreateEnquiryController> {
  final int index;
  final String title;
  final bool showTitle;
  final bool showCloseButton;
  final Function()? onClose;

  const ServiceLayout({
    super.key,
    required this.index,
    required this.title,
    required this.showTitle,
    this.onClose,
    this.showCloseButton = false,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      ServiceTextfields serviceTextfield = controller.serviceTextfields[index];

      return controller.isInitializing.value
          ? const Center(
              child: CircularProgressIndicator.adaptive(),
            )
          : Column(
              children: [
                16.vspace,
                if (showTitle) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        title,
                        style: Get.theme.textTheme.titleMedium,
                      ),
                      if (showCloseButton)
                        IconButton(
                          onPressed: onClose,
                          icon: Icon(UIcons.regularRounded.cross_small),
                        ),
                    ],
                  ),
                  16.vspace,
                ],
                LabeledTextField(
                  labelName: TrConstants.serviceFor.tr,
                  fieldHintText: TrConstants.serviceForHintText.tr,
                  textFieldState: serviceTextfield.serviceForState,
                ),
                16.vspace,
                VerticalsLabeledDropdown(
                  labelName: TrConstants.vertical.tr,
                  hint: TrConstants.selectVertical.tr,
                  dropdownState: serviceTextfield.verticalState,
                  onSelected: (vertical) =>
                      controller.onVerticalChange(vertical, index),
                  onClear: () => controller.removeVertical(index),
                  selectedValue: serviceTextfield.selectedVertical,
                  isRequired: true,
                ),
                16.vspace,
                // if (serviceTextfield.selectedVertical != null) ...[
                ServicesLabeledDropdown(
                  labelName: TrConstants.services.tr,
                  hint: TrConstants.selectService.tr,
                  enabled: serviceTextfield.selectedVertical != null,
                  dropdownState: serviceTextfield.serviceState,
                  onSelected: (id) => controller.onServiceChange(id, index),
                  onClear: () => controller.removeService(index),
                  selectedValue: serviceTextfield.selectedService,
                  isRequired: true,
                  onAddService: () => controller.onAddService(index),
                  vertical: serviceTextfield.selectedVertical?.id,
                ),
                16.vspace,
                // ],
                LabeledTextField(
                  labelName: TrConstants.serviceRemark.tr,
                  fieldHintText: TrConstants.serviceRemarkHintText.tr,
                  textFieldState: serviceTextfield.serviceRemarkState,
                ),
                16.vspace,
              ],
            );
    });
  }
}
