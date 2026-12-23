import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/vendor_types_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/tas_alert_dialog_box.dart';
import 'package:uicons/uicons.dart';

class ActivateDeactivateVendorTypeDialog
    extends GetView<VendorTypesController> {
  final String name;
  final bool isActive;
  final Function() onConfirm;
  const ActivateDeactivateVendorTypeDialog(
      {super.key,
      required this.name,
      required this.isActive,
      required this.onConfirm});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => TasAlertDialogBox(
        icon: UIcons.regularRounded.redo,
        title: TrConstants.vendorType.tr,
        subTitle:
            'Are you sure you want to ${isActive == true ? 'Deactivate' : 'Activate'} this \nVendorType: $name? ',
        buttonLabel: isActive == true ? 'Deactivate' : 'Activate',
        onPressed: onConfirm,
        isLoading: controller.isActivatingOrDeactivating.value,
        backButtonText: TrConstants.cancel,
        showErrorButton: isActive,
      ),
    );
  }
}
