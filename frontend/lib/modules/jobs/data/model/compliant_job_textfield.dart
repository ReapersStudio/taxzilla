import 'package:extension_kit/extension_kit.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/compliant_job.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/compliant_job_info.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/modules/services/domain/entities/service.dart';
import 'package:taxzilla_app/modules/services/domain/entities/vertical.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/domain/resources/extensions/text_field_state_extension.dart';

class CompliantJobTextField {
  String id;
  TextFieldState agentState;
  FilterUserData? agent;
  TextFieldState accountState;
  FilterUserData? account;
  TextFieldState verticalState;
  Vertical? vertical;
  TextFieldState serviceState;
  Service? service;
  TextFieldState startAtState;
  DateTime? startAt;
  TextFieldState dueAtState;
  DateTime? dueAt;
  TextFieldState serviceForState;
  TextFieldState serviceRemarkState;

  CompliantJobTextField({
    required this.id,
    this.account,
    required this.accountState,
    this.agent,
    required this.agentState,
    this.service,
    required this.serviceState,
    this.startAt,
    required this.startAtState,
    this.dueAt,
    required this.dueAtState,
    required this.serviceForState,
    required this.serviceRemarkState,
    this.vertical,
    required this.verticalState,
  });

  factory CompliantJobTextField.initial() {
    return CompliantJobTextField(
      id: '',
      accountState: TextFieldState(),
      agentState: TextFieldState(),
      verticalState: TextFieldState(),
      serviceState: TextFieldState(),
      startAtState: TextFieldState(),
      dueAtState: TextFieldState(),
      serviceForState: TextFieldState(),
      serviceRemarkState: TextFieldState(),
    );
  }

  bool get isValid {
    if (account == null) {
      accountState.error('Account Required');
      return false;
    }
    accountState.clearError();

    if (service == null) {
      serviceState.error('Service Required');
      return false;
    }
    serviceState.clearError();

    if (startAt == null) {
      startAtState.error('Start Date Required');
      return false;
    }
    startAtState.clearError();

    if (dueAt == null) {
      dueAtState.error('Due Date Required');
      return false;
    }
    dueAtState.clearError();

    return true;
  }
}

extension CompliantJobTextfieldConvertor on CompliantJobInfo {
  CompliantJobTextField get toCompliantJobTextField {
    return CompliantJobTextField(
      id: id,
      accountState: TextFieldState()..controller.text = account?.name ?? '',
      account: account?.toFilterUserData(),
      serviceState: TextFieldState()..controller.text = service?.name ?? '',
      service: service,
      startAtState: TextFieldState()
        ..controller.text = startAt?.toDDMMMYYYYWithSpace ?? '',
      startAt: startAt,
      dueAtState: TextFieldState()
        ..controller.text = dueAt?.toDDMMMYYYYWithSpace ?? '',
      dueAt: dueAt,
      agentState: TextFieldState()
        ..controller.text = account?.agent?.name.fullName ?? '',
      agent: account?.agent?.toFilterUserData(),
      verticalState: TextFieldState()
        ..controller.text = service?.vertical?.name ?? '',
      vertical: service?.vertical,
      serviceRemarkState: TextFieldState()
        ..controller.text = serviceRemark ?? '',
      serviceForState: TextFieldState()..controller.text = serviceFor ?? '',
    );
  }
}

extension CompliantJobTextFieldX on CompliantJob? {
  List<CompliantJobTextField> get toCompliantJobTextFields {
    if (this?.jobs.isNullOrEmpty() ?? true) return [];

    return this!.jobs!.map((e) => e.toCompliantJobTextField).toList();
  }
}

extension CompliantJobTextfieldExtension on List<CompliantJobTextField> {
  bool get isValid {
    for (var field in this) {
      if (field.account == null) return false;
      if (field.service == null) return false;
      if (field.startAt == null) return false;
      if (field.dueAt == null) return false;
    }
    return true;
  }
}

extension CompliantJobTextfieldExt on List<CompliantJobInfo> {
  bool get isValid {
    for (var field in this) {
      if (field.account == null) return false;
      if (field.service == null) return false;
      if (field.startAt == null) return false;
      if (field.dueAt == null) return false;
    }
    return true;
  }
}
