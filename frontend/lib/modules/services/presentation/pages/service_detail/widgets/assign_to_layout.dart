import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employees/widgets/employees_labeled_dropdown.dart';
import 'package:taxzilla_app/modules/services/data/model/textfileds/cro_based_assign_to_textfield.dart';
import 'package:taxzilla_app/modules/services/domain/resources/process_assign_type.dart';
import 'package:taxzilla_app/modules/services/presentation/controllers/service_controller.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/service_detail/widgets/cro_based_assign_layout.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section.dart';

class AssignToLayout extends GetView<ServiceController> {
  const AssignToLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        ProcessAssignType? selectedAssignType =
            controller.processTextfields.value.assignType;
        FilterUserData? selectedAssignTo =
            controller.processTextfields.value.assignTo;
        List<CroBasedAssignToTextfield> croFields =
            controller.processTextfields.value.croBasedAssignTo;

        return controller.isFetchingService.value
            ? const Center(
                child: CircularProgressIndicator.adaptive(),
              )
            : Section(
                title: TrConstants.assignTo.tr,
                children: [
                  LabeledDropdown(
                    labelName: TrConstants.assignType.tr,
                    dropDownState:
                        controller.processTextfields.value.assignTypeState,
                    hint: TrConstants.assignType.tr,
                    enableSearch: false,
                    requestFocusOnTap: false,
                    selectedValue: selectedAssignType == null
                        ? null
                        : LabeledDropdownValue(
                            id: selectedAssignType.id,
                            name: selectedAssignType.name,
                          ),
                    items: ProcessAssignType.values
                        .map(
                            (e) => LabeledDropdownValue(id: e.id, name: e.name))
                        .toList(),
                    onSelected: (id) =>
                        controller.onChangeProcessAssignType(id),
                  ),
                  16.vspace,
                  if (selectedAssignType == ProcessAssignType.direct) ...[
                    EmployeesLabeledDropdown(
                      labelName: TrConstants.assignTo.tr,
                      hint: TrConstants.selectAssignTo.tr,
                      dropdownState:
                          controller.processTextfields.value.assignToState,
                      selectedValue: selectedAssignTo,
                      onSelected: (user) =>
                          controller.onChangeProcessAssignTo(user),
                    ),
                    16.vspace,
                  ],
                  if (selectedAssignType == ProcessAssignType.croBased) ...[
                    ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: croFields.length,
                      itemBuilder: (context, croIndex) {
                        final CroBasedAssignToTextfield textfields = controller
                            .processTextfields.value.croBasedAssignTo[croIndex];

                        return CroBasedAssignLayout(
                          textfields: textfields,
                          onSelectCro: (user) =>
                              controller.onSelectCro(croIndex, user),
                          onSelectPro: (user) =>
                              controller.onSelectPro(croIndex, user),
                          onAddCroBasedAssign:
                              controller.addCroBasedAssignedToForProcess,
                          selectedCro: textfields.cro,
                          selectedPro: textfields.pro,
                          title:
                              'Assign To ${croFields.length > 1 ? croIndex + 1 : ''}',
                          showCloseButton: croFields.length > 1,
                          showAddButton: croIndex == croFields.length - 1,
                          onClose: () => controller
                              .onRemoveCroBasedAssignedToForProcess(croIndex),
                        );
                      },
                    ),
                    16.vspace,
                  ],
                ],
              );
      },
    );
  }
}
