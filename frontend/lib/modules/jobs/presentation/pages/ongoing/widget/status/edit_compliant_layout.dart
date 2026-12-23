import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/presentation/pages/widget/accounts_labeled_dropdown.dart';
import 'package:taxzilla_app/modules/external/presentation/pages/widgets/agents_labeled_dropdown.dart';
import 'package:taxzilla_app/modules/jobs/data/model/compliant_job_textfield.dart';
import 'package:taxzilla_app/modules/services/domain/entities/service.dart';
import 'package:taxzilla_app/modules/services/domain/entities/vertical.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/services/dropdown/services_labeled_dropdown.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/vertical/widgets/verticals_labeled_dropdown.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/secondary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';

class EditCompliantLayout extends StatelessWidget {
  final bool isFetching;
  final CompliantJobTextField compliantJobTextField;
  final Function(FilterUserData?) onSelectAgent;
  final Function() onClearAgent;
  final Function(FilterUserData?) onSelectAccount;
  final Function() onClearAccount;
  final Function(Vertical?) onSelectVertical;
  final Function() onClearVertical;
  final Function(Service?) onSelectService;
  final Function() onClearService;
  final Function() onSelectJobStartDate;
  final Function() onSelectJobDueDate;
  final Function() onCancel;
  final Function() onAddOrUpdate;
  final bool isAddOrUpdating;

  const EditCompliantLayout({
    super.key,
    required this.compliantJobTextField,
    required this.isFetching,
    required this.onClearAccount,
    required this.onClearAgent,
    required this.onClearService,
    required this.onClearVertical,
    required this.onSelectAccount,
    required this.onSelectAgent,
    required this.onSelectJobDueDate,
    required this.onSelectJobStartDate,
    required this.onSelectService,
    required this.onSelectVertical,
    required this.onCancel,
    required this.onAddOrUpdate,
    required this.isAddOrUpdating,
  });

  @override
  Widget build(BuildContext context) {
    return isFetching
        ? const Center(child: CircularProgressIndicator())
        : Column(
            spacing: 12,
            mainAxisSize: MainAxisSize.min,
            children: [
              AgentsLabeledDropdown(
                isRequired: true,
                labelName: TrConstants.clientAgent.tr,
                hint: TrConstants.clientAgentName.tr,
                onSelected: onSelectAgent,
                dropdownState: compliantJobTextField.agentState,
                selectedValue: compliantJobTextField.agent,
                onClear: onClearAgent,
              ),
              AccountsLabeledDropdown(
                labelName: TrConstants.client.tr,
                hint: TrConstants.selectClient.tr,
                agentId: compliantJobTextField.agent?.id,
                dropdownState: compliantJobTextField.accountState,
                onSelected: onSelectAccount,
                onClear: onClearAccount,
                selectedValue: compliantJobTextField.account,
                isRequired: true,
              ),
              VerticalsLabeledDropdown(
                labelName: TrConstants.vertical.tr,
                hint: TrConstants.selectVertical.tr,
                dropdownState: compliantJobTextField.verticalState,
                onSelected: onSelectVertical,
                onClear: onClearVertical,
                selectedValue: compliantJobTextField.vertical,
                isRequired: true,
              ),
              ServicesLabeledDropdown(
                labelName: TrConstants.service.tr,
                hint: TrConstants.selectService.tr,
                dropdownState: compliantJobTextField.serviceState,
                onSelected: onSelectService,
                isRequired: true,
                selectedValue: compliantJobTextField.service,
                onClear: onClearService,
              ),
              LabeledTextField(
                labelName: TrConstants.serviceFor.tr,
                fieldHintText: TrConstants.serviceForHintText.tr,
                textFieldState: compliantJobTextField.serviceForState,
              ),
              LabeledTextField(
                labelName: TrConstants.serviceRemark.tr,
                fieldHintText: TrConstants.serviceRemarkHintText.tr,
                textFieldState: compliantJobTextField.serviceRemarkState,
              ),
              Row(
                spacing: 12,
                children: [
                  Expanded(
                    child: LabeledTextField(
                      labelName: 'Compliant Job Start Date',
                      fieldHintText: 'Select Compliant Job Start Date',
                      textFieldState: compliantJobTextField.startAtState,
                      onTap: onSelectJobStartDate,
                      readOnly: true,
                      isRequired: true,
                    ),
                  ),
                  Expanded(
                    child: LabeledTextField(
                      isRequired: true,
                      labelName: 'Compliant Job Due Date',
                      fieldHintText: 'Select Compliant Job Due Date',
                      textFieldState: compliantJobTextField.dueAtState,
                      onTap: onSelectJobDueDate,
                      readOnly: true,
                    ),
                  ),
                ],
              ),
              12.vspace,
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                spacing: 12,
                children: [
                  SecondaryButton.small(
                    label: 'Cancel',
                    onPressed: onCancel,
                  ),
                  PrimaryButton.small(
                    label: compliantJobTextField.id.isEmpty ? 'Add' : 'Update',
                    isLoading: isAddOrUpdating,
                    onPressed: onAddOrUpdate,
                  ),
                ],
              ),
            ],
          );
  }
}
