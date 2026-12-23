import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/presentation/pages/widget/accounts_labeled_dropdown.dart';
import 'package:taxzilla_app/modules/configs/domain/entities/job_status.dart';
import 'package:taxzilla_app/modules/enquiry/domain/resources/create_enquiry_type.dart';
import 'package:taxzilla_app/modules/external/presentation/pages/widgets/agents_labeled_dropdown.dart';
import 'package:taxzilla_app/modules/jobs/presentation/controllers/create_job_controller.dart';
import 'package:taxzilla_app/modules/services/domain/resources/repeat_type.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/services/dropdown/services_labeled_dropdown.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/vertical/widgets/verticals_labeled_dropdown.dart';
import 'package:taxzilla_app/modules/tasks/domain/resources/enum/task_document_status.dart';
import 'package:taxzilla_app/modules/tasks/domain/resources/enum/task_payment_status.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/action_drawer_header.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/custom_switch.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';

class CreateJobLayout extends GetView<CreateJobController> {
  final bool showBackButton;
  final bool showCloseButton;

  const CreateJobLayout({
    super.key,
    this.showBackButton = false,
    this.showCloseButton = true,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      JobStatus? jobStatus = controller.selectedJobStatus?.value;
      TaskDocumentStatus? documentStatus =
          controller.selectedDocumentStatus?.value;
      TaskPaymentStatus? paymentStatus =
          controller.selectedPaymentStatus?.value;

      return controller.isInitializing.value
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ActionDrawerHeader(
                  title: TrConstants.createJob.tr,
                  showBackButton: showBackButton,
                  showCloseButton: showCloseButton,
                ),
                16.vspace,
                SegmentedButton<CreateEnquiryType>(
                  segments: CreateEnquiryType.values
                      .map(
                        (e) => ButtonSegment<CreateEnquiryType>(
                          value: e,
                          label: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Text(
                              e.name,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                  selected: <CreateEnquiryType>{controller.createType.value},
                  onSelectionChanged: controller.onSelectCreateType,
                  showSelectedIcon: false,
                ),
                16.vspace,
                if (controller.haveMigrationPermission.value) ...[
                  CustomSwitch(
                    value: controller.isOldJob.value,
                    onChangedValue: controller.onChangedIsOldJob,
                    labelText: 'Is Old Job',
                  ),
                  16.vspace,
                ],
                if (controller.isOldJob.value) ...[
                  LabeledTextField(
                    labelName: TrConstants.jobId.tr,
                    fieldHintText: TrConstants.jobId.tr,
                    textFieldState: controller.jobIdState.value,
                  ),
                  16.vspace,
                  LabeledTextField(
                    readOnly: true,
                    onTap: controller.onSelectOldJobDate,
                    labelName: TrConstants.date.tr,
                    fieldHintText: TrConstants.date.tr,
                    textFieldState: controller.oldJobDateState.value,
                    isRequired: true,
                  ),
                  16.vspace,
                  LabeledDropdown(
                    isRequired: true,
                    hint: TrConstants.jobStatus.tr,
                    items: controller.jobStatusList
                        .map((e) =>
                            LabeledDropdownValue(id: e.name, name: e.name))
                        .toList(),
                    dropDownState: controller.jobStatusState.value,
                    onSelected: controller.onChangeJobStatus,
                    selectedValue: jobStatus == null
                        ? null
                        : LabeledDropdownValue(
                            id: jobStatus.name, name: jobStatus.name),
                  ),
                  16.vspace,
                  LabeledDropdown(
                    hint: TrConstants.documentStatus.tr,
                    items: TaskDocumentStatus.values
                        .map(
                            (e) => LabeledDropdownValue(id: e.id, name: e.name))
                        .toList(),
                    dropDownState: controller.documentStatusState.value,
                    onSelected: controller.onSelectDocumentStatus,
                    selectedValue: documentStatus == null
                        ? null
                        : LabeledDropdownValue(
                            id: documentStatus.name, name: documentStatus.name),
                  ),
                  16.vspace,
                  LabeledDropdown(
                    hint: TrConstants.paymentStatus.tr,
                    items: TaskPaymentStatus.values
                        .map(
                            (e) => LabeledDropdownValue(id: e.id, name: e.name))
                        .toList(),
                    dropDownState: controller.paymentStatusState.value,
                    onSelected: controller.onSelectPaymentStatus,
                    selectedValue: paymentStatus == null
                        ? null
                        : LabeledDropdownValue(
                            id: paymentStatus.name, name: paymentStatus.name),
                  ),
                  16.vspace,
                  CustomSwitch(
                    value: controller.canRecur.value,
                    onChangedValue: controller.onChangedCanRecur,
                    labelText: 'Can Recur',
                  ),
                  16.vspace,
                ],
                if (controller.createType.value == CreateEnquiryType.agent) ...[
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
                LabeledTextField(
                  labelName: TrConstants.serviceFor.tr,
                  fieldHintText: TrConstants.serviceForHintText.tr,
                  textFieldState: controller.serviceForState.value,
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
                  labelName: TrConstants.serviceRemark.tr,
                  fieldHintText: TrConstants.serviceRemarkHintText.tr,
                  textFieldState: controller.serviceRemarkState.value,
                ),
                16.vspace,
                LabeledTextField(
                  labelName: TrConstants.periodRemark.tr,
                  fieldHintText: TrConstants.periodRemarkHintText.tr,
                  textFieldState: controller.periodRemarkState.value,
                ),
                16.vspace,
                if (controller.selectedService != null &&
                    controller.selectedService?.value.repeatType.toRepeatType !=
                        RepeatType.once) ...[
                  LabeledTextField(
                    readOnly: true,
                    onTap: controller.selectDueAt,
                    labelName: TrConstants.dueOrExpiryDate.tr,
                    fieldHintText: TrConstants.dueOrExpiryDate.tr,
                    textFieldState: controller.dueAtState.value,
                  ),
                  16.vspace,
                ],
                SizedBox(
                  width: context.width,
                  child: PrimaryButton(
                    onPressed: controller.createJob,
                    isLoading: controller.isCreatingJob.value,
                    label: TrConstants.createJob.tr,
                  ),
                ),
              ],
            );
    });
  }
}
