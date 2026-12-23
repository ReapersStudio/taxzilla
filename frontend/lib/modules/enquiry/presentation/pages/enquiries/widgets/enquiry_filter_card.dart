import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/presentation/pages/widget/accounts_multi_dropdown.dart';
import 'package:taxzilla_app/modules/enquiry/domain/resources/agent_filter_type.dart';
import 'package:taxzilla_app/modules/enquiry/domain/resources/enquiry_status.dart';
import 'package:taxzilla_app/modules/enquiry/domain/resources/header_type.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/controller/enquiries_controller.dart';
import 'package:taxzilla_app/modules/external/presentation/pages/widgets/agents_multi_dropdown.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employees/widgets/employees_multi_dropdown.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/services/dropdown/services_multi_dropdown.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/vertical/widgets/verticals_multi_dropdown.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/domain/resources/enum/user_role.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/filter_action_buttons.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:uicons/uicons.dart';

class EnquiryFilterCard extends GetView<EnquiriesController> {
  final HeaderType headerType;
  final PopoverController popoverController;

  const EnquiryFilterCard({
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
              () => controller.isFetchingEnquiries.value
                  ? const Center(child: CircularProgressIndicator())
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
                        if (headerType == HeaderType.ejNo) ...[
                          LabeledTextField(
                            labelName: TrConstants.enquiryJobNo.tr,
                            fieldHintText: TrConstants.enquiryJobNo.tr,
                            textFieldState: controller.enquiryIdState.value,
                          ),
                          16.vspace,
                        ],
                        if (headerType == HeaderType.enquiredOn) ...[
                          LabeledTextField(
                            labelName: TrConstants.enquiredOn.tr,
                            fieldHintText: TrConstants.enquiredOn.tr,
                            textFieldState:
                                controller.enquiredOnDateState.value,
                            onTap: controller.onSelectEnquiredOnFilter,
                          ),
                          16.vspace,
                        ],
                        if (headerType == HeaderType.followUp) ...[
                          LabeledTextField(
                            labelName: TrConstants.followUp.tr,
                            fieldHintText: TrConstants.followUp.tr,
                            textFieldState: controller.followupDateState.value,
                            onTap: controller.onSelectFollowUpFilter,
                          ),
                          16.vspace,
                        ],
                        if (headerType == HeaderType.status) ...[
                          LabeledDropdown(
                            requestFocusOnTap: false,
                            labelName: TrConstants.enquiryStatus.tr,
                            hint: TrConstants.enquiryStatus.tr,
                            onSelected: controller.onEnquiryStatusFilterChange,
                            dropDownState: controller.enquiryStatusState.value,
                            items: enquiryStatusList
                                .map(
                                  (e) => LabeledDropdownValue(
                                    id: e.id,
                                    name: e.name,
                                  ),
                                )
                                .toList(),
                            selectedValue: LabeledDropdownValue(
                              id: controller
                                  .selectedEnquiryStatusFilter.value.id,
                              name: controller
                                  .selectedEnquiryStatusFilter.value.name,
                            ),
                          ),
                          16.vspace,
                        ],
                        if (headerType == HeaderType.agent) ...[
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
                              hint: TrConstants.agentHintText.tr,
                              selectedValues: controller.agentsFilteredData,
                              dropdownState: controller.agentState.value,
                              onSelected: controller.onChangeAgent,
                            ),
                            16.vspace,
                          ],
                        ],
                        if (headerType == HeaderType.client) ...[
                          AccountsMultiDropdown(
                            labelName: TrConstants.client.tr,
                            hint: TrConstants.client.tr,
                            selectedValues: controller.accountsFilteredData,
                            dropdownState: controller.accountState.value,
                            onSelected: controller.onChangeAccount,
                          ),
                          16.vspace
                        ],
                        if (headerType == HeaderType.assignedTo) ...[
                          EmployeesMultiDropdown(
                            labelName: TrConstants.assignedTo.tr,
                            hint: TrConstants.assignedTo.tr,
                            dropdownState: controller.assignedToState.value,
                            selectedValues: controller.assignedToFilteredData,
                            onSelected: controller.onChangeAssignedTo,
                            roles: [UserRole.admin, UserRole.cro],
                          ),
                          16.vspace,
                        ],
                        if (headerType == HeaderType.service) ...[
                          ServicesMultiDropdown(
                            labelName: TrConstants.services.tr,
                            hint: TrConstants.services.tr,
                            selectedValues: controller.serviceFilteredData,
                            onSelected: controller.onChangeService,
                            dropdownState: controller.serviceFilterState.value,
                          ),
                          16.vspace
                        ],
                        if (headerType == HeaderType.vertical) ...[
                          VerticalsMultiDropdown(
                            labelName: TrConstants.vertical.tr,
                            hint: TrConstants.vertical.tr,
                            selectedValues: controller.verticalFilteredData,
                            onSelected: controller.onChangeVertical,
                            dropdownState: controller.verticalFilterState.value,
                          ),
                          16.vspace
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
