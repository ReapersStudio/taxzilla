import 'package:taxzilla_app/modules/enquiry/domain/entities/work_period.dart';

class ChangeStatusRequest {
  final String status;
  final String? reason;
  final WorkPeriod? workPeriod;

  ChangeStatusRequest({
    required this.status,
    this.reason,
    this.workPeriod,
  });

  Map<String, dynamic> toJson() => {
        'status': status,
        if (reason != null) 'reason': reason,
        if (workPeriod != null) 'workPeriod': workPeriod!.toJson(),
      };
}
