import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/countries_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/tas_alert_dialog_box.dart';
import 'package:uicons/uicons.dart';

class ActivateDeactivateCountryDialog extends GetView<CountriesController> {
  final String name;
  final bool isActive;
  final Function() onConfirm;
  const ActivateDeactivateCountryDialog({
    super.key,
    required this.name,
    required this.isActive,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() => TasAlertDialogBox(
          icon: UIcons.regularRounded.world,
          title: TrConstants.country.tr,
          subTitle:
              'Are you sure you want to ${isActive == true ? 'Deactivate' : 'Activate'} this \nCountry: $name? ',
          buttonLabel: isActive == true ? 'Deactivate' : 'Activate',
          onPressed: onConfirm,
          isLoading: controller.isActivatingOrDeactivating.value,
          backButtonText: TrConstants.cancel.tr,
          showErrorButton: isActive,
        ));
  }
}
