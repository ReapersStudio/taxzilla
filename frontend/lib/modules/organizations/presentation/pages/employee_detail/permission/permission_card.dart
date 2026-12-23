import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/custom_checkbox.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section_title.dart';

class PermissionCard extends StatelessWidget {
  final bool isEnabled;
  final String sectionTitle;
  final bool access;
  final bool haveChild;
  final Function(bool? value) onAccessChanged;

  final bool? view;
  final Function(bool? value)? onViewChanged;
  final bool? viewAll;
  final Function(bool? value)? onViewAllChanged;
  final bool? viewOwn;
  final Function(bool? value)? onViewOwnChanged;
  final bool? create;
  final Function(bool? value)? onCreateChanged;
  final bool? edit;
  final Function(bool? value)? onEditChanged;
  final bool? editAll;
  final Function(bool? value)? onEditAllChanged;
  final bool? editOwn;
  final Function(bool? value)? onEditOwnChanged;
  final bool? activate;
  final Function(bool? value)? onActivateChanged;
  final bool? deactivate;
  final Function(bool? value)? onDeactivateChanged;
  final bool? approve;
  final Function(bool? value)? onApproveChanged;

  /// Only for Enquiry
  final bool? assignEmployee;
  final Function(bool? value)? onAssignEmployeeChanged;

  // only for Configs
  final bool? editQuoteOfTheDay;
  final Function(bool? value)? onEditQuoteOfTheDayChanged;
  final bool? editPrefixes;
  final Function(bool? value)? onEditPrefixesChanged;
  final bool? editRoles;
  final Function(bool? value)? onEditRolesChanged;
  final bool? manageTaskStatus;
  final Function(bool? value)? onManageTaskStatusChanged;

  // only for Employee
  final bool? editEmployeePermissions;
  final Function(bool? value)? onEditEmployeePermissionsChanged;
  final bool? viewEmployeePermissions;
  final Function(bool? value)? onViewEmployeePermissionsChanged;

  // only for Password
  final bool? viewPasswordLogs;
  final Function(bool? value)? onViewPasswordLogsChanged;

  const PermissionCard({
    super.key,
    required this.access,
    required this.isEnabled,
    this.haveChild = true,
    required this.sectionTitle,
    required this.onAccessChanged,
    this.activate,
    this.onActivateChanged,
    this.approve,
    this.onApproveChanged,
    this.create,
    this.onCreateChanged,
    this.deactivate,
    this.onDeactivateChanged,
    this.edit,
    this.onEditChanged,
    this.editOwn,
    this.onEditOwnChanged,
    this.editAll,
    this.onEditAllChanged,
    this.view,
    this.onViewChanged,
    this.viewOwn,
    this.onViewOwnChanged,
    this.viewAll,
    this.onViewAllChanged,
    this.assignEmployee,
    this.onAssignEmployeeChanged,
    // Configs
    this.editQuoteOfTheDay,
    this.onEditQuoteOfTheDayChanged,
    this.editPrefixes,
    this.onEditPrefixesChanged,
    this.editRoles,
    this.onEditRolesChanged,
    this.manageTaskStatus,
    this.onManageTaskStatusChanged,
    // only for Employee
    this.editEmployeePermissions,
    this.onEditEmployeePermissionsChanged,
    this.onViewEmployeePermissionsChanged,
    this.viewEmployeePermissions,
    // only for Password
    this.viewPasswordLogs,
    this.onViewPasswordLogsChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle.small(
          title: sectionTitle,
        ),
        8.vspace,
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Card(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                8.vspace,
                CustomCheckbox(
                  title: 'Can able to ${TrConstants.access.tr} $sectionTitle',
                  enabled: isEnabled,
                  checkboxValue: access,
                  onChanged: onAccessChanged,
                ),
                16.vspace,
                if (view != null) ...[
                  CustomCheckbox(
                    title: 'Can able to ${TrConstants.view.tr} $sectionTitle',
                    enabled: isEnabled,
                    checkboxValue: view!,
                    onChanged: onViewChanged ?? (_) {},
                  ),
                  16.vspace,
                ],
                if (viewAll != null) ...[
                  CustomCheckbox(
                    title:
                        'Can able to ${TrConstants.viewAll.tr} $sectionTitle',
                    enabled: isEnabled,
                    checkboxValue: viewAll!,
                    onChanged: onViewAllChanged ?? (_) {},
                  ),
                  16.vspace,
                ],
                if (viewOwn != null) ...[
                  CustomCheckbox(
                    title:
                        'Can able to ${TrConstants.viewOwn.tr} $sectionTitle',
                    enabled: isEnabled,
                    checkboxValue: viewOwn!,
                    onChanged: onViewOwnChanged ?? (_) {},
                  ),
                  16.vspace,
                ],
                if (create != null) ...[
                  CustomCheckbox(
                    title: 'Can able to ${TrConstants.create.tr} $sectionTitle',
                    enabled: isEnabled,
                    checkboxValue: create!,
                    onChanged: onCreateChanged ?? (_) {},
                  ),
                  16.vspace,
                ],
                if (edit != null) ...[
                  CustomCheckbox(
                    title: 'Can able to ${TrConstants.edit.tr} $sectionTitle',
                    enabled: isEnabled,
                    checkboxValue: edit!,
                    onChanged: onEditChanged ?? (_) {},
                  ),
                  16.vspace,
                ],
                if (editAll != null) ...[
                  CustomCheckbox(
                    title:
                        'Can able to ${TrConstants.editAll.tr} $sectionTitle',
                    enabled: isEnabled,
                    checkboxValue: editAll!,
                    onChanged: onEditAllChanged ?? (_) {},
                  ),
                  16.vspace,
                ],
                if (editOwn != null) ...[
                  CustomCheckbox(
                    title:
                        'Can able to ${TrConstants.editOwn.tr} $sectionTitle',
                    enabled: isEnabled,
                    checkboxValue: editOwn!,
                    onChanged: onEditOwnChanged ?? (_) {},
                  ),
                  16.vspace,
                ],
                if (activate != null) ...[
                  CustomCheckbox(
                    title:
                        'Can able to ${TrConstants.activate.tr} $sectionTitle',
                    enabled: isEnabled,
                    checkboxValue: activate!,
                    onChanged: onActivateChanged ?? (_) {},
                  ),
                  16.vspace,
                ],
                if (deactivate != null) ...[
                  CustomCheckbox(
                    title:
                        'Can able to ${TrConstants.deactivate.tr} $sectionTitle',
                    enabled: isEnabled,
                    checkboxValue: deactivate!,
                    onChanged: onDeactivateChanged ?? (_) {},
                  ),
                  16.vspace,
                ],
                if (assignEmployee != null) ...[
                  CustomCheckbox(
                    title: 'Can able to ${TrConstants.assignedEmployee.tr}',
                    enabled: isEnabled,
                    checkboxValue: assignEmployee!,
                    onChanged: onAssignEmployeeChanged ?? (_) {},
                  ),
                  16.vspace,
                ],
                if (editQuoteOfTheDay != null) ...[
                  CustomCheckbox(
                    title: 'Can able to ${TrConstants.editQuoteOfTheDay.tr}',
                    enabled: isEnabled,
                    checkboxValue: editQuoteOfTheDay!,
                    onChanged: onEditQuoteOfTheDayChanged ?? (_) {},
                  ),
                  16.vspace,
                ],
                if (editPrefixes != null) ...[
                  CustomCheckbox(
                    title: 'Can able to ${TrConstants.editPrefixes.tr}',
                    enabled: isEnabled,
                    checkboxValue: editPrefixes!,
                    onChanged: onEditPrefixesChanged ?? (_) {},
                  ),
                  16.vspace,
                ],
                if (editRoles != null) ...[
                  CustomCheckbox(
                    title: 'Can able to ${TrConstants.editRoles.tr}',
                    enabled: isEnabled,
                    checkboxValue: editRoles!,
                    onChanged: onEditRolesChanged ?? (_) {},
                  ),
                  16.vspace,
                ],
                if (manageTaskStatus != null) ...[
                  CustomCheckbox(
                    title: 'Can able to ${TrConstants.manageTaskStatus.tr}',
                    enabled: isEnabled,
                    checkboxValue: manageTaskStatus!,
                    onChanged: onManageTaskStatusChanged ?? (_) {},
                  ),
                  16.vspace,
                ],
                if (approve != null) ...[
                  CustomCheckbox(
                    title:
                        'Can able to ${TrConstants.approve.tr} $sectionTitle',
                    enabled: isEnabled,
                    checkboxValue: approve!,
                    onChanged: onApproveChanged ?? (_) {},
                  ),
                  16.vspace,
                ],
                if (editEmployeePermissions != null) ...[
                  CustomCheckbox(
                    title:
                        'Can able to ${TrConstants.editEmployeePermissions.tr}',
                    enabled: isEnabled,
                    checkboxValue: editEmployeePermissions!,
                    onChanged: onEditEmployeePermissionsChanged ?? (_) {},
                  ),
                  16.vspace,
                ],
                if (viewEmployeePermissions != null) ...[
                  CustomCheckbox(
                    title:
                        'Can able to ${TrConstants.viewEmployeePermissions.tr}',
                    enabled: isEnabled,
                    checkboxValue: viewEmployeePermissions!,
                    onChanged: onViewEmployeePermissionsChanged ?? (_) {},
                  ),
                  16.vspace,
                ],
                if (viewPasswordLogs != null) ...[
                  CustomCheckbox(
                    title: 'Can able to ${TrConstants.viewPasswordLogs.tr}',
                    enabled: isEnabled,
                    checkboxValue: viewPasswordLogs!,
                    onChanged: onViewPasswordLogsChanged ?? (_) {},
                  ),
                  16.vspace,
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}
