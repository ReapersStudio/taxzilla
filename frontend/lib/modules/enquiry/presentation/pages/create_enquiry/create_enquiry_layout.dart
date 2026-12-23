import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/presentation/pages/widget/accounts_labeled_dropdown.dart';
import 'package:taxzilla_app/modules/enquiry/domain/resources/create_enquiry_type.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/controller/create_enquiry_controller.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/pages/create_enquiry/service_card.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/pages/create_enquiry/service_layout.dart';
import 'package:taxzilla_app/modules/external/presentation/pages/widgets/agents_labeled_dropdown.dart';
import 'package:taxzilla_app/modules/home/presentation/widgets/shrinkable_icon_button.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employees/widgets/employees_labeled_dropdown.dart';
import 'package:taxzilla_app/shared/domain/resources/enum/user_role.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:uicons/uicons.dart';

class CreateEnquiryLayout extends GetView<CreateEnquiryController> {
  const CreateEnquiryLayout({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        return controller.isInitializing.value
            ? const Center(
                child: CircularProgressIndicator.adaptive(),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (controller.createType.value ==
                      CreateEnquiryType.agent) ...[
                    AgentsLabeledDropdown(
                      isRequired: true,
                      labelName: TrConstants.clientAgent.tr,
                      hint: TrConstants.clientAgentName.tr,
                      onSelected: controller.onSelectAgent,
                      dropdownState: controller.agentState.value,
                      selectedValue: controller.selectedAgent?.value,
                      onClear: controller.clearAgent,
                      onAddAgent: controller.onAddAgent,
                    ),
                  ],
                  if (controller.selectedAgent != null) 16.vspace,
                  if (controller.createType.value == CreateEnquiryType.direct ||
                      controller.selectedAgent != null ||
                      (controller.selectedAgent != null)) ...[
                    AccountsLabeledDropdown(
                      labelName:
                          controller.createType.value == CreateEnquiryType.agent
                              ? TrConstants.subClient.tr
                              : TrConstants.client.tr,
                      hint:
                          controller.createType.value == CreateEnquiryType.agent
                              ? TrConstants.selectSubClientName.tr
                              : TrConstants.selectClient.tr,
                      agentId: controller.selectedAgent?.value.id,
                      dropdownState: controller.clientState.value,
                      onSelected: controller.onClientChange,
                      onClear: controller.clearClient,
                      selectedValue: controller.selectedClient?.value,
                      isRequired: true,
                      onAddAccount: controller.onAddClient,
                    ),
                  ],
                  ServiceLayout(
                    title: 'Service',
                    showTitle: false,
                    showCloseButton: false,
                    index: controller.isEdit.value
                        ? controller.selectedServiceForEdit.value
                        : controller.serviceTextfields.length - 1,
                  ),
                  LabeledTextField(
                    labelName: TrConstants.enquiredOn.tr,
                    fieldHintText: TrConstants.enquiredOn.tr,
                    textFieldState: controller.enquiredOnState.value,
                    readOnly: true,
                    isRequired: true,
                    onTap: controller.selectEnquiredOnForCreate,
                  ),
                  16.vspace,
                  LabeledTextField(
                    labelName: TrConstants.nextFollowUpDate.tr,
                    fieldHintText: TrConstants.nextFollowUpDate.tr,
                    textFieldState: controller.followUpState.value,
                    readOnly: true,
                    isRequired: true,
                    onTap: controller.selectFollowUpDateForCreate,
                  ),
                  16.vspace,
                  EmployeesLabeledDropdown(
                    isRequired: true,
                    roles: [UserRole.cro, UserRole.admin],
                    labelName: TrConstants.assignTo.tr,
                    hint: TrConstants.assignTo.tr,
                    onSelected: controller.onSelectAssignedTo,
                    dropdownState: controller.assignToState.value,
                    selectedValue: controller.assignTo?.value,
                    onClear: controller.clearEmployee,
                  ),
                  16.vspace,
                  Align(
                    alignment: Alignment.centerRight,
                    child: Padding(
                      padding: 8.allPadding,
                      child: ShrinkableIconButton(
                        icon: UIcons.regularRounded.plus,
                        label: 'Another Service',
                        onPressed: controller.addServiceTextfields,
                      ),
                    ),
                  ),
                  ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: controller.selectedServices.length,
                    itemBuilder: (context, index) {
                      return Obx(
                        () => controller.selectedServices[index].service != null
                            ? ServiceCard(
                                vertical: controller.selectedServices[index]
                                        .vertical?.name ??
                                    '',
                                service: controller.selectedServices[index]
                                        .service?.name ??
                                    '',
                                serviceFor: controller
                                        .selectedServices[index].serviceFor ??
                                    '',
                                serviceRemark: controller
                                        .selectedServices[index]
                                        .serviceRemark ??
                                    '',
                                onClose: () =>
                                    controller.onRemoveServiceTextField(index),
                                onEdit: () =>
                                    controller.onEditServiceTextField(index),
                              )
                            : const SizedBox(),
                      );
                    },
                  ),
                  16.vspace,
                  SizedBox(
                    width: context.width,
                    child: PrimaryButton(
                      onPressed: controller.createEnquiry,
                      isLoading: controller.isCreatingEnquiry.value,
                      label: TrConstants.createEnquiry.tr,
                    ),
                  ),
                ],
              );
      },
    );
  }
}
