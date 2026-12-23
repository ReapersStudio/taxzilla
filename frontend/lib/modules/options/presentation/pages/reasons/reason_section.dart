import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/domain/entities/reason.dart';
import 'package:taxzilla_app/modules/options/domain/resources/reason_type.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/reasons_controller.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section.dart';
import 'package:uicons/uicons.dart';

class ReasonSection extends GetView<ReasonsController> {
  final ReasonType reasonType;

  const ReasonSection({
    super.key,
    required this.reasonType,
  });

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Get.theme;
    return Obx(() {
      List<Reason> reasons = controller.getReasonsOfType(reasonType);

      return controller.isFetchingReasons.value
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Section(
              title: reasonType.name,
              trailing: controller.reasonType?.value != reasonType
                  ? IconButton(
                      onPressed: () => controller.showTextField(reasonType),
                      icon: Icon(
                        UIcons.regularRounded.plus,
                        size: AppSizes.iconSize,
                      ),
                    )
                  : null,
              children: reasons.isEmpty &&
                      controller.reasonType?.value != reasonType
                  ? []
                  : [
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: reasons.length,
                        itemBuilder: (context, index) {
                          return ListTile(
                            title: Text(
                              reasons[index].reason ?? '',
                              style: theme.textTheme.bodyMedium,
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (controller.selectedReason?.value ==
                                    reasons[index])
                                  IconButton(
                                    onPressed: () => controller.clear(),
                                    icon: Icon(UIcons.regularRounded.cross),
                                    iconSize: AppSizes.iconSize,
                                  ),
                                IconButton(
                                  onPressed: () => controller
                                      .selectReasonForEdit(reasons[index]),
                                  icon: Icon(UIcons.regularRounded.edit),
                                  iconSize: AppSizes.iconSize,
                                ),
                                IconButton(
                                  onPressed: () =>
                                      controller.onDeactivate(reasons[index]),
                                  icon: Icon(UIcons.regularRounded.trash),
                                  iconSize: AppSizes.iconSize,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                      Visibility(
                        visible: controller.reasonType?.value == reasonType,
                        child: AnimatedSwitcher(
                          duration: 500.milliseconds,
                          child: LabeledTextField(
                            suffixIcon: IconButton(
                              icon: controller.isCreatingReason.value
                                  ? const SizedBox(
                                      height: 16,
                                      width: 16,
                                      child: CircularProgressIndicator(),
                                    )
                                  : Icon(controller.showCloseButton.value
                                      ? UIcons.regularRounded.cross
                                      : UIcons.regularRounded.disk),
                              onPressed: controller.showCloseButton.value
                                  ? controller.clear
                                  : controller.createOrUpdateReason,
                              iconSize: AppSizes.iconSize,
                            ),
                            labelName: TrConstants.reason.tr,
                            keyboardType: TextInputType.name,
                            fieldHintText: TrConstants.enterTheReason.tr,
                            textFieldState: controller.reasonState.value,
                            textCapitalization: TextCapitalization.words,
                            textInputAction: TextInputAction.done,
                            onChanged: controller.onchangedTextfield,
                            onFieldSubmitted: (_) =>
                                controller.createOrUpdateReason(),
                          ),
                        ),
                      ),
                    ],
            );
    });
  }
}
