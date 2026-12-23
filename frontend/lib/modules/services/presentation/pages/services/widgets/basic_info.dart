import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/services/domain/entities/vertical.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';

class ServiceBasicInfoCard extends StatelessWidget {
  final TextFieldState nameState;
  final TextFieldState descriptionState;
  final TextFieldState verticalState;
  final List<Vertical> verticals;
  final Vertical? selectedVertical;
  final Function(String? id)? onSelectVertical;

  const ServiceBasicInfoCard({
    super.key,
    required this.descriptionState,
    required this.nameState,
    required this.onSelectVertical,
    required this.selectedVertical,
    required this.verticalState,
    required this.verticals,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            TrConstants.basicInfo.tr,
            style: Get.theme.textTheme.titleMedium,
          ),
          16.vspace,
          LabeledTextField(
            labelName: TrConstants.serviceName.tr,
            keyboardType: TextInputType.name,
            fieldHintText: TrConstants.enterServiceName.tr,
            textFieldState: nameState,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
          ),
          16.vspace,
          LabeledTextField(
            labelName: TrConstants.description.tr,
            keyboardType: TextInputType.text,
            fieldHintText: TrConstants.description.tr,
            textFieldState: descriptionState,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
            maxLines: 4,
          ),
          16.vspace,
          LabeledDropdown(
            dropDownState: verticalState,
            hint: TrConstants.vertical.tr,
            selectedValue: selectedVertical == null
                ? null
                : LabeledDropdownValue(
                    id: selectedVertical!.id,
                    name: selectedVertical!.name,
                  ),
            items: verticals
                .map((e) => LabeledDropdownValue(id: e.id, name: e.name))
                .toList(),
            onSelected: onSelectVertical,
          ),
        ],
      ),
    );
  }
}
