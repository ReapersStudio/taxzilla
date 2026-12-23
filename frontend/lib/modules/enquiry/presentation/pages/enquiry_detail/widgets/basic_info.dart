import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/presentation/pages/widget/accounts_labeled_dropdown.dart';
import 'package:taxzilla_app/modules/enquiry/domain/resources/enquiry_status.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/controller/enquiry_controller.dart';
import 'package:taxzilla_app/modules/external/presentation/pages/widgets/agents_labeled_dropdown.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employees/widgets/employees_labeled_dropdown.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/services/dropdown/services_labeled_dropdown.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/vertical/widgets/verticals_labeled_dropdown.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/domain/resources/enum/user_role.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/error_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/profile_picture.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section_title.dart';
import 'package:uicons/uicons.dart';

class EnquiryBasicDetails extends GetView<EnquiryController> {
  const EnquiryBasicDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      EnquiryStatus? selectedEnquiryStatus =
          controller.selectedEnquiryStatus?.value;
      EnquiryStatus? status = controller.enquiry?.value.status.toEnquiryStatus;

      return controller.isFetchingEnquiry.value
          ? const Center(child: CircularProgressIndicator.adaptive())
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    const BackButton(),
                    Expanded(
                      child: SectionTitle(
                        title: controller.enquiry?.value.enquiryId ??
                            TrConstants.enquiryDetails.tr,
                      ),
                    ),
                  ],
                ),
                16.vspace,
                SectionTitle(
                  title: TrConstants.basicInfo.tr,
                  trailing: Row(
                    children: [
                      IconButton(
                        onPressed: controller.updateEnquiry,
                        icon: controller.isUpdatingEnquiry.value
                            ? const SizedBox(
                                height: 16,
                                width: 16,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                ),
                              )
                            : Icon(
                                UIcons.regularRounded.disk,
                                size: 16,
                              ),
                      ),
                      4.hspace,
                    ],
                  ),
                ),
                12.vspace,
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      children: [
                        Column(
                          children: [
                            if (controller.selectedAgent?.value != null) ...[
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
                              16.vspace,
                            ],
                            AccountsLabeledDropdown(
                              labelName: TrConstants.client.tr,
                              hint: TrConstants.selectClient.tr,
                              dropdownState: controller.clientState.value,
                              onSelected: controller.onClientChange,
                              onClear: controller.clearClient,
                              selectedValue: controller.selectedClient?.value,
                              isRequired: true,
                              onAddAccount: controller.onAddClient,
                              agentId: controller.selectedAgent?.value.id,
                            ),
                            16.vspace,
                            VerticalsLabeledDropdown(
                              labelName: TrConstants.vertical.tr,
                              hint: TrConstants.selectVertical.tr,
                              dropdownState: controller.verticalState.value,
                              onSelected: controller.onVerticalChange,
                              onClear: controller.clearVertical,
                              selectedValue: controller.selectedVertical?.value,
                              isRequired: true,
                            ),
                            16.vspace,
                            ServicesLabeledDropdown(
                              labelName: TrConstants.services.tr,
                              hint: TrConstants.selectService.tr,
                              enabled: controller.selectedVertical != null,
                              dropdownState: controller.serviceState.value,
                              onSelected: controller.onServiceChange,
                              onClear: controller.clearService,
                              selectedValue: controller.selectedService?.value,
                              isRequired: true,
                              onAddService: controller.onAddService,
                              vertical: controller.selectedVertical?.value.id,
                            ),
                            16.vspace,
                            LabeledTextField(
                              labelName: TrConstants.serviceFor.tr,
                              fieldHintText: TrConstants.serviceForHintText.tr,
                              textFieldState: controller.serviceForState.value,
                            ),
                            16.vspace,
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                16.vspace,
                Card(
                  child: Padding(
                    padding: 12.allPadding,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        LabeledDropdown(
                          requestFocusOnTap: false,
                          labelName: TrConstants.enquiryStatus.tr,
                          hint: TrConstants.enquiryStatus.tr,
                          onSelected: controller.onSelectEnquiryStatus,
                          dropDownState: controller.enquiryStatusState.value,
                          items: enquiryStatusList
                              .map(
                                (e) => LabeledDropdownValue(
                                  id: e.id,
                                  name: e.name,
                                ),
                              )
                              .toList(),
                          selectedValue: selectedEnquiryStatus == null
                              ? null
                              : LabeledDropdownValue(
                                  id: selectedEnquiryStatus.id,
                                  name: selectedEnquiryStatus.name,
                                ),
                        ),
                        12.vspace,
                        if (controller
                            .cancelledReasonState.text.isNotEmpty) ...[
                          LabeledTextField(
                            labelName: TrConstants.cancelledReason.tr,
                            fieldHintText: TrConstants.cancelledReason.tr,
                            textFieldState:
                                controller.cancelledReasonState.value,
                            readOnly: true,
                          ),
                          12.vspace,
                        ],
                        LabeledTextField(
                          labelName: TrConstants.enquiredOn.tr,
                          fieldHintText: TrConstants.enquiredOn.tr,
                          textFieldState: controller.enquiredOnState.value,
                          onTap: controller.selectEnquiredOnDate,
                          readOnly: true,
                        ),
                        12.vspace,
                        LabeledTextField(
                          labelName: TrConstants.nextFollowUpDate.tr,
                          fieldHintText: TrConstants.nextFollowUpDate.tr,
                          textFieldState: controller.followUpState.value,
                          onTap: controller.selectFollowUpDate,
                          readOnly: true,
                        ),
                        12.vspace,
                        if (status == EnquiryStatus.overdue) ...[
                          Align(
                            alignment: Alignment.centerRight,
                            child: Padding(
                              padding: 8.horizontalPadding,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Icon(
                                    Icons.warning_rounded,
                                    color: Get.theme.colorScheme.error,
                                    size: 16,
                                  ),
                                  4.hspace,
                                  Text(
                                    status!.name,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: Get.textTheme.bodySmall
                                        ?.copyWith(fontWeight: FontWeight.w600),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          12.vspace,
                        ],
                        // if (controller.showWorkPeriod) ...[
                        //   LabeledTextField(
                        //     labelName: TrConstants.workPeriod.tr,
                        //     fieldHintText: TrConstants.workPeriod.tr,
                        //     textFieldState: controller.workPeriodState.value,
                        //     onTap: controller.selectWorkPeriod,
                        //     readOnly: true,
                        //   ),
                        //   12.vspace,
                        // ],
                        EmployeesLabeledDropdown(
                          isRequired: true,
                          labelName: TrConstants.assignedTo.tr,
                          hint: TrConstants.assignedTo.tr,
                          onSelected: controller.onSelectEmployee,
                          dropdownState: controller.assignedToState.value,
                          selectedValue: controller.selectedEmployee?.value,
                          onClear: controller.clearEmployee,
                          roles: [UserRole.cro, UserRole.admin],
                        ),
                      ],
                    ),
                  ),
                ),
                16.vspace,
                Card(
                  child: Padding(
                    padding: 12.allPadding,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Created By',
                          style: Get.textTheme.titleSmall,
                        ),
                        12.vspace,
                        Row(
                          children: [
                            ProfilePicture(
                              image: controller
                                  .enquiry?.value.createdBy?.profilePicture,
                              radius: 24,
                            ),
                            12.hspace,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  controller.creatorName,
                                  style: Get.textTheme.titleMedium,
                                ),
                                4.vspace,
                                Text(
                                  controller.enquiry?.value.createdAt
                                          .toDayDDMMMYYYY ??
                                      '',
                                  style: Get.textTheme.labelSmall,
                                ),
                              ],
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                16.vspace,
                Padding(
                  padding: 16.allPadding,
                  child: AnimatedSwitcher(
                    duration: 300.ms,
                    child: SizedBox(
                      width: Get.size.width,
                      child: controller.enquiry?.value.isActive == true
                          ? ErrorButton(
                              label: TrConstants.deactivate.tr,
                              onPressed: controller.onActivateDeactivate,
                              isLoading:
                                  controller.isActivatingOrDeactivating.value,
                            )
                          : PrimaryButton(
                              label: TrConstants.activate.tr,
                              onPressed: controller.onActivateDeactivate,
                              isLoading:
                                  controller.isActivatingOrDeactivating.value,
                            ),
                    ),
                  ),
                ),
              ],
            );
    });
  }
}
