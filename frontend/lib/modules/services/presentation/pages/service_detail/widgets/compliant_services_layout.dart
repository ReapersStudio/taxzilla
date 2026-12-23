import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/pages/create_enquiry/service_card.dart';
import 'package:taxzilla_app/modules/home/presentation/widgets/shrinkable_icon_button.dart';
import 'package:taxzilla_app/modules/services/presentation/controllers/service_controller.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/service_detail/widgets/compliant_service_layout.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section.dart';
import 'package:uicons/uicons.dart';

class CompliantServicesLayout extends GetView<ServiceController> {
  final bool isCreate;
  const CompliantServicesLayout({super.key, this.isCreate = false});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      int editIndex = controller.serviceTextfields.length - 1;

      return controller.isInitializing.value ||
              controller.isFetchingService.value
          ? const Center(
              child: CircularProgressIndicator.adaptive(),
            )
          : Section(
              title: TrConstants.compliantServices.tr,
              children: [
                ListView.builder(
                  padding: EdgeInsets.zero,
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: controller.selectedServices.length,
                  itemBuilder: (context, index) {
                    return Obx(
                      () => controller.selectedServices[index].service != null
                          ? ServiceCard(
                              isRemoving:
                                  controller.isRemovingCompliantService.value,
                              vertical: controller
                                      .selectedServices[index].vertical?.name ??
                                  '',
                              service: controller
                                      .selectedServices[index].service?.name ??
                                  '',
                              onClose: () =>
                                  controller.onRemoveServiceTextField(
                                      controller
                                          .selectedServices[index].service,
                                      isCreate: isCreate),
                            )
                          : const SizedBox(),
                    );
                  },
                ),
                16.vspace,
                CompliantServiceLayout(
                  index: editIndex,
                ),
                if (controller.serviceTextfields[editIndex].selectedVertical !=
                        null &&
                    controller.serviceTextfields[editIndex].selectedService !=
                        null)
                  Align(
                    alignment: Alignment.centerRight,
                    child: Padding(
                      padding: 8.allPadding,
                      child: ShrinkableIconButton(
                        icon: UIcons.regularRounded.plus,
                        label: 'Add Service',
                        onPressed: controller.addServiceTextFields,
                        isLoading: controller.isAddingCompliantService.value,
                      ),
                    ),
                  ),
                16.vspace,
              ],
            );
    });
  }
}
