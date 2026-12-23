import 'package:extension_kit/extension_kit.dart';
import 'package:taxzilla_app/modules/services/data/model/request/service/cro_based_assign.dart';
import 'package:taxzilla_app/modules/services/domain/entities/recur_at.dart';
import 'package:taxzilla_app/modules/services/domain/resources/process_assign_type.dart';
import 'package:taxzilla_app/modules/services/domain/resources/recurrence_frequency.dart';

class ProcessRequest {
  String? assignType;
  String? assignTo;
  List<CroBasedAssign>? croBasedAssignTo;
  String? name;
  RecurAt? dueAt;

  ProcessRequest({
    this.assignType,
    this.assignTo,
    this.croBasedAssignTo,
    this.name,
    this.dueAt,
  });

  Map<String, dynamic> toJson() => {
        if (assignType != null) 'assignType': assignType,
        if (assignTo != null) 'assignTo': assignTo,
        if (croBasedAssignTo.isNotNullOrEmpty())
          'croBasedAssignTo': croBasedAssignTo!.map((e) => e.toJson()).toList(),
        if (name != null) 'name': name,
        if (dueAt != null) 'dueAt': dueAt!.toJson(),
      };

  bool get isValid {
    if (assignType == null ||
        dueAt == null ||
        (dueAt?.type.toRecurrenceFrequency != RecurrenceFrequency.daily &&
            (dueAt?.dayOfMonth == null &&
                dueAt?.dayOfWeek == null &&
                dueAt?.dayOfYear == null &&
                dueAt?.interval == null &&
                dueAt?.monthOfHalfYearly == null &&
                dueAt?.monthOfQuarter == null &&
                dueAt?.monthOfYear == null &&
                dueAt?.weekOfMonth == null))) {
      return false;
    }

    return true;
  }

  (bool, String) isProcessValid() {
    if (assignType == null) {
      return (false, 'Assign type missing');
    }

    if (assignType.toProcessAssignType() == ProcessAssignType.croBased) {
      if (croBasedAssignTo.isNullOrEmpty()) return (false, 'CRO & PRO Missing');

      for (var i = 0; i < croBasedAssignTo!.length; i++) {
        if (croBasedAssignTo![i].cro == null) {
          return (false, 'CRO missing in Assign To ${i + 1}');
        }
        if (croBasedAssignTo![i].pro == null) {
          return (false, 'PRO missing in Assign To ${i + 1}');
        }

        continue;
      }
    }

    if (dueAt == null) {
      return (false, 'Due at missing');
    }

    if (dueAt?.type == null) {
      return (false, 'Due recurrence type missing');
    }

    if (dueAt?.type.toRecurrenceFrequency != RecurrenceFrequency.daily &&
        (dueAt?.dayOfMonth == null &&
            dueAt?.dayOfWeek == null &&
            dueAt?.dayOfYear == null &&
            dueAt?.interval == null &&
            dueAt?.monthOfHalfYearly == null &&
            dueAt?.monthOfQuarter == null &&
            dueAt?.monthOfYear == null &&
            dueAt?.weekOfMonth == null)) {
      return (false, 'Due at missing');
    }

    return (true, '');
  }
}
