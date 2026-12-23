import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/doc_types_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/tas_alert_dialog_box.dart';
import 'package:uicons/uicons.dart';

class ActivateDeactivateDocTypeDialog extends GetView<DocTypesController> {
  final String name;
  final bool isActive;
  final Function() onConfirm;

  const ActivateDeactivateDocTypeDialog({
    super.key,
    required this.name,
    required this.isActive,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => TasAlertDialogBox(
        icon: UIcons.regularRounded.document,
        title: 'Are you sure?',
        subTitle: 'You want to ${isActive ? 'Deactivate' : 'Activate'} $name? ',
        buttonLabel: isActive ? 'Deactivate' : 'Activate',
        onPressed: onConfirm,
        isLoading: controller.isActivatingOrDeactivating.value,
        backButtonText: TrConstants.cancel,
        showErrorButton: isActive,
      ),
    );
  }
}
