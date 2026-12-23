import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/services/presentation/controllers/service_pricing_controller.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/service_detail/pricing/pricing_layout.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:uicons/uicons.dart';

class ServicePricingPage extends GetView<ServicePricingController> {
  const ServicePricingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return controller.isInitializing.value
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: controller.fees.length,
                              itemBuilder: (context, index) {
                                return PricingLayout(
                                  title: TrConstants.fees.tr,
                                  textFields: controller.fees[index],
                                  onChangeGstIncluded: (value) => controller
                                      .onChangeFeesGstIncluded(value, index),
                                  onSelectCurrency: (id) => controller
                                      .onChangeFeesCurrency(id, index),
                                  trailing: index == 0
                                      ? null
                                      : IconButton(
                                          iconSize: 16,
                                          icon:
                                              Icon(UIcons.regularRounded.cross),
                                          onPressed: () => controller
                                              .removeFeesTextField(index),
                                        ),
                                );
                              },
                            ),
                            16.vspace,
                            PrimaryButton(
                              label: TrConstants.addFees.tr,
                              onPressed: controller.addFeesTextField,
                            )
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            PricingLayout(
                              title: TrConstants.serviceCharge.tr,
                              textFields: controller.serviceCharge.value,
                              onSelectCurrency:
                                  controller.onSelectServiceChargeCurrency,
                              onChangeGstIncluded:
                                  controller.onChangeServiceChargeGstIncluded,
                              onChangedCurrentAmount:
                                  controller.onChangedCurrentAmount,
                              onChangedOriginalAmount:
                                  controller.onChangedOriginalAmount,
                            ),
                            16.vspace,
                            PricingLayout(
                              title: TrConstants.totalAmount.tr,
                              textFields: controller.totalAmount.value,
                              onSelectCurrency:
                                  controller.onSelectTotalAmountCurrency,
                              onChangeGstIncluded:
                                  controller.onChangeTotalAmountGstIncluded,
                            ),
                            16.vspace,
                          ],
                        ),
                      ),
                    ],
                  ),
                  16.vspace,
                  SizedBox(
                    width: context.width,
                    child: PrimaryButton(
                      label: TrConstants.updatePricing.tr,
                      onPressed: controller.updatePricing,
                      isLoading: controller.isUpdatingService.value,
                    ),
                  ),
                ],
              ),
            );
    });
  }
}
