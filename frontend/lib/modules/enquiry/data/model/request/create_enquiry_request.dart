import 'package:extension_kit/extension_kit.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/multi_service.dart';

class CreateEnquiryRequest {
  String account;
  String? service;
  String? agent;
  String? assignedTo;
  DateTime? followup;
  DateTime? enquiredOn;
  String? serviceFor;
  String? serviceRemark;
  List<MultiService>? services;

  CreateEnquiryRequest({
    required this.account,
    this.agent,
    this.service,
    this.assignedTo,
    this.followup,
    this.enquiredOn,
    this.serviceFor,
    this.serviceRemark,
    this.services,
  });

  Map<String, dynamic> toJson() {
    return {
      'account': account,
      if (service != null) 'service': service,
      if (agent != null) 'agent': agent,
      if (assignedTo != null) 'assignedTo': assignedTo,
      if (followup != null) 'followup': followup?.toLocal().toIso8601String(),
      if (enquiredOn != null)
        'enquiredOn': enquiredOn?.toLocal().toIso8601String(),
      if (serviceFor != null) 'serviceFor': serviceFor,
      if (serviceRemark != null) 'serviceRemark': serviceRemark,
      if (services.isNotNullOrEmpty())
        'services': services!.map((e) => e.toJson()).toList(),
    };
  }
}
