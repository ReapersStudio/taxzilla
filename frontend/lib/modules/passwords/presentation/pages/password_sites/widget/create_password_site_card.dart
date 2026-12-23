import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/passwords/presentation/controllers/password_sites_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/action_drawer_header.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';

class CreatePasswordSiteCard extends GetView<PasswordSitesController> {
  const CreatePasswordSiteCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingPasswordSites.value
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ActionDrawerHeader(
                  title: controller.isEdit.value
                      ? TrConstants.updateVendorType.tr
                      : TrConstants.createVendorType.tr,
                ),
                16.vspace,
                LabeledTextField(
                  isRequired: true,
                  labelName: TrConstants.title.tr,
                  keyboardType: TextInputType.name,
                  fieldHintText: TrConstants.title.tr,
                  textFieldState: controller.titleState.value,
                  textInputAction: TextInputAction.next,
                ),
                16.vspace,
                LabeledTextField(
                  isRequired: true,
                  labelName: TrConstants.url.tr,
                  fieldHintText: TrConstants.enterUrl.tr,
                  keyboardType: TextInputType.url,
                  textFieldState: controller.urlState.value,
                  textInputAction: TextInputAction.next,
                ),
                16.vspace,
                LabeledTextField(
                  labelName: TrConstants.expiresInDays.tr,
                  fieldHintText: TrConstants.expiresInDays.tr,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  textFieldState: controller.expiresInDaysState.value,
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (p0) =>
                      controller.createOrUpdatePasswordSite,
                ),
                16.vspace,
                PrimaryButton(
                  onPressed: controller.createOrUpdatePasswordSite,
                  isLoading: controller.isCreatingPasswordSite.value,
                  label: controller.isEdit.value
                      ? TrConstants.update.tr
                      : TrConstants.create.tr,
                ),
              ],
            ),
    );
  }
}
