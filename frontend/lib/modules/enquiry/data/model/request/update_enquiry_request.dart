import 'package:extension_kit/extension_kit.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/request/create_enquiry_request.dart';
import 'package:taxzilla_app/modules/enquiry/domain/entities/work_period.dart';

class UpdateEnquiryRequest extends CreateEnquiryRequest {
  WorkPeriod? workPeriod;

  UpdateEnquiryRequest({
    required super.account,
    required super.service,
    super.assignedTo,
    super.enquiredOn,
    super.followup,
    super.serviceFor,
    super.services,
    this.workPeriod,
  });

  @override
  Map<String, dynamic> toJson() {
    return {
      'account': account,
      'service': service,
      if (serviceFor != null) 'serviceFor': serviceFor,
      if (workPeriod != null) 'workPeriod': workPeriod!.toJson(),
      if (enquiredOn != null)
        'enquiredOn': enquiredOn?.toLocal().toIso8601String(),
      if (assignedTo != null) 'assignedTo': assignedTo,
      if (followup != null) 'followup': followup?.toLocal().toIso8601String(),
      if (enquiredOn != null)
        'enquiredOn': enquiredOn?.toLocal().toIso8601String(),
      if (serviceFor != null) 'serviceFor': serviceFor,
      if (services.isNotNullOrEmpty()) 'services': services,
    };
  }
}
