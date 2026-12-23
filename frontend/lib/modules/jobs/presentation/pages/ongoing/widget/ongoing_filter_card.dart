import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/presentation/pages/widget/accounts_multi_dropdown.dart';
import 'package:taxzilla_app/modules/enquiry/domain/resources/agent_filter_type.dart';
import 'package:taxzilla_app/modules/external/presentation/pages/widgets/agents_multi_dropdown.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employees/widgets/employees_multi_dropdown.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/services/dropdown/services_multi_dropdown.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/vertical/widgets/verticals_multi_dropdown.dart';
import 'package:taxzilla_app/modules/tasks/domain/resources/enum/job_header_type.dart';
import 'package:taxzilla_app/modules/tasks/domain/resources/enum/task_document_status.dart';
import 'package:taxzilla_app/modules/tasks/domain/resources/enum/task_payment_status.dart';
import 'package:taxzilla_app/modules/jobs/presentation/controllers/ongoing_controller.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/domain/resources/enum/user_role.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/filter_action_buttons.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/multi_select_labeled_dropdown.dart';
import 'package:uicons/uicons.dart';

class OngoingFilterCard extends GetView<OngoingController> {
  final JobHeaderType headerType;
  final PopoverController popoverController;

  const OngoingFilterCard({
    super.key,
    required this.headerType,
    required this.popoverController,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: context.isDesktop ? context.width / 3 : context.width - 36,
        ),
        child: Card(
          elevation: 64,
          margin: 16.allPadding,
          child: Padding(
            padding: 16.allPadding,
            child: Obx(
              () => controller.isInitializing.value
                  ? const Center(
                      child: CircularProgressIndicator(),
                    )
                  : Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              TrConstants.filter.tr,
                              style: Get.textTheme.titleMedium,
                            ),
                            IconButton(
                              onPressed: controller.onPopOverClose,
                              icon: Icon(
                                UIcons.regularStraight.cross,
                                size: 16,
                              ),
                            ),
                          ],
                        ),
                        16.vspace,
                        if (headerType == JobHeaderType.jobNo) ...[
                          LabeledTextField(
                            labelName: TrConstants.jobId.tr,
                            fieldHintText: TrConstants.jobId.tr,
                            textFieldState: controller.jobIdState.value,
                            textInputAction: TextInputAction.done,
                            onFieldSubmitted: (_) => controller.onFilter(),
                          ),
                          16.vspace
                        ],
                        if (headerType == JobHeaderType.dueDate) ...[
                          LabeledTextField(
                            labelName: TrConstants.dueOrExpiryDate.tr,
                            fieldHintText: TrConstants.dueOrExpiryDate.tr,
                            textFieldState: controller.dueDateState.value,
                            onTap: controller.onSelectDueAtFilter,
                            readOnly: true,
                          ),
                          16.vspace
                        ],
                        if (headerType == JobHeaderType.createdAt) ...[
                          LabeledTextField(
                            labelName: TrConstants.dueOrExpiryDate.tr,
                            fieldHintText: TrConstants.dueOrExpiryDate.tr,
                            textFieldState: controller.dueDateState.value,
                            onTap: controller.onSelectDueAtFilter,
                            readOnly: true,
                          ),
                          16.vspace
                        ],
                        if (headerType == JobHeaderType.client) ...[
                          AccountsMultiDropdown(
                            labelName: TrConstants.client.tr,
                            hint: TrConstants.client.tr,
                            selectedValues: controller.clientsFilteredData,
                            dropdownState: controller.clientState.value,
                            onSelected: controller.onChangeClient,
                          ),
                          16.vspace
                        ],
                        if (headerType == JobHeaderType.agent) ...[
                          LabeledDropdown(
                            requestFocusOnTap: false,
                            labelName: TrConstants.agentFilterType.tr,
                            hint: TrConstants.agentFilterTypeHintText.tr,
                            onSelected: controller.onChangeAgentFilterType,
                            isLoading: controller.isInitializing.value,
                            dropDownState:
                                controller.agentFilterTypeState.value,
                            items: AgentFilterType.values
                                .map(
                                  (e) => LabeledDropdownValue(
                                    id: e.id,
                                    name: e.name,
                                  ),
                                )
                                .toList(),
                            selectedValue: controller.agentFilterType == null
                                ? null
                                : LabeledDropdownValue(
                                    id: controller.agentFilterType!.value.id,
                                    name:
                                        controller.agentFilterType!.value.name,
                                  ),
                          ),
                          16.vspace,
                          if (controller.agentFilterType?.value ==
                              AgentFilterType.agent) ...[
                            AgentsMultiDropdown(
                              labelName: TrConstants.agent.tr,
                              hint: TrConstants.agent.tr,
                              selectedValues: controller.agentsFilteredData,
                              dropdownState: controller.agentState.value,
                              onSelected: controller.onChangeAgent,
                            ),
                            16.vspace
                          ],
                        ],
                        if (headerType == JobHeaderType.status) ...[
                          MultiSelectLabeledDropdown(
                            labelName: TrConstants.jobStatus.tr,
                            hint: TrConstants.jobStatus.tr,
                            requestFocusOnTap: false,
                            items: controller.jobStatusList
                                .map((e) => LabeledDropdownValue(
                                      id: e.name,
                                      name: e.name,
                                    ))
                                .toList(),
                            dropDownState: controller.jobStatusState.value,
                            selectedValues: controller.jobStatusFilteredData
                                .map(
                                  (e) => LabeledDropdownValue(
                                      id: e.name, name: e.name),
                                )
                                .toList(),
                            onSelected: controller.onSelectJobStatusFilter,
                          ),
                          8.vspace,
                        ],
                        if (headerType == JobHeaderType.documentStatus) ...[
                          MultiSelectLabeledDropdown(
                            labelName: TrConstants.documentStatus.tr,
                            hint: TrConstants.documentStatus.tr,
                            requestFocusOnTap: false,
                            items: TaskDocumentStatus.values
                                .map((e) => LabeledDropdownValue(
                                      id: e.name,
                                      name: e.name,
                                    ))
                                .toList(),
                            dropDownState: controller.documentStatusState.value,
                            selectedValues:
                                controller.documentStatusFilteredData
                                    .map(
                                      (e) => LabeledDropdownValue(
                                          id: e.name, name: e.name),
                                    )
                                    .toList(),
                            onSelected: controller.onSelectDocumentStatusFilter,
                          ),
                          8.vspace,
                        ],
                        if (headerType == JobHeaderType.paymentStatus) ...[
                          MultiSelectLabeledDropdown(
                            labelName: TrConstants.paymentStatus.tr,
                            hint: TrConstants.paymentStatus.tr,
                            requestFocusOnTap: false,
                            items: TaskPaymentStatus.values
                                .map((e) => LabeledDropdownValue(
                                      id: e.name,
                                      name: e.name,
                                    ))
                                .toList(),
                            dropDownState: controller.paymentStatusState.value,
                            selectedValues: controller.paymentStatusFilteredData
                                .map(
                                  (e) => LabeledDropdownValue(
                                      id: e.name, name: e.name),
                                )
                                .toList(),
                            onSelected: controller.onSelectPaymentStatusFilter,
                          ),
                          8.vspace,
                        ],
                        if (headerType == JobHeaderType.pro) ...[
                          EmployeesMultiDropdown(
                            labelName: TrConstants.assignedTo.tr,
                            hint: TrConstants.assignedTo.tr,
                            dropdownState: controller.assignedToState.value,
                            selectedValues: controller.assignedToFilteredData,
                            onSelected: controller.onSelectAssignedTo,
                          ),
                          8.vspace,
                        ],
                        if (headerType == JobHeaderType.cro) ...[
                          EmployeesMultiDropdown(
                            labelName: TrConstants.cro.tr,
                            hint: TrConstants.cro.tr,
                            dropdownState: controller.croState.value,
                            selectedValues: controller.croFilteredData,
                            onSelected: controller.onSelectCRO,
                            roles: [UserRole.cro],
                          ),
                          8.vspace,
                        ],
                        if (headerType == JobHeaderType.service) ...[
                          ServicesMultiDropdown(
                            labelName: TrConstants.services.tr,
                            hint: TrConstants.services.tr,
                            selectedValues: controller.serviceFilteredData,
                            onSelected: controller.onChangeService,
                            dropdownState: controller.serviceFilterState.value,
                          ),
                          16.vspace,
                        ],
                        if (headerType == JobHeaderType.vertical) ...[
                          VerticalsMultiDropdown(
                            labelName: TrConstants.vertical.tr,
                            hint: TrConstants.vertical.tr,
                            selectedValues: controller.verticalFilteredData,
                            onSelected: controller.onChangeVertical,
                            dropdownState: controller.verticalFilterState.value,
                          ),
                          16.vspace,
                        ],
                        FilterActionButtons(
                          onClearFilter: controller.onFilterClear,
                          onFilter: controller.onFilter,
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
