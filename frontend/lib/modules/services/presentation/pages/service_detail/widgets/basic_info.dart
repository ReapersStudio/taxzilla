import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/passwords/presentation/widget/password_sites_multi_dropdown.dart';
import 'package:taxzilla_app/modules/services/presentation/controllers/service_controller.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/vertical/widgets/verticals_labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section.dart';

class ServiceBasicInfo extends GetView<ServiceController> {
  const ServiceBasicInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingService.value
          ? const Center(
              child: CircularProgressIndicator.adaptive(),
            )
          : Section(
              title: TrConstants.basicInfo.tr,
              children: [
                VerticalsLabeledDropdown(
                  labelName: TrConstants.vertical.tr,
                  hint: TrConstants.selectVertical.tr,
                  dropdownState: controller.verticalState.value,
                  onSelected: controller.onSelectVertical,
                  onClear: controller.clearVertical,
                  selectedValue: controller.selectedVertical?.value,
                  isRequired: true,
                ),
                16.vspace,
                LabeledTextField(
                  isRequired: true,
                  labelName: TrConstants.serviceName.tr,
                  keyboardType: TextInputType.name,
                  fieldHintText: TrConstants.enterServiceName.tr,
                  textFieldState: controller.nameState.value,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                ),
                16.vspace,
                LabeledTextField(
                  labelName: TrConstants.serviceDescription.tr,
                  keyboardType: TextInputType.text,
                  fieldHintText: TrConstants.enterServiceDescription.tr,
                  textFieldState: controller.descriptionState.value,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  maxLines: 4,
                ),
                16.vspace,
                PasswordSitesMultiDropdown(
                  labelName: TrConstants.sites.tr,
                  hint: 'Select Sites',
                  dropdownState: controller.sitesState.value,
                  selectedValues: controller.selectedSites,
                  onSelected: controller.onSelectSite,
                ),
                16.vspace,
              ],
            ),
    );
  }
}
