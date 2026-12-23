import 'package:get/get.dart';

enum ReasonType {
  documentRejected(id: 'documentRejected', name: 'Document Rejected'),
  enquiryCancelled(id: 'enquiryCancelled', name: 'Enquiry Cancelled'),
  enquiryFollowup(id: 'enquiryFollowup', name: 'Enquiry Followup'),
  jobCancelled(id: 'jobCancelled', name: 'Job Cancelled');

  const ReasonType({
    required this.id,
    required this.name,
  });

  final String id;
  final String name;
}

extension ReasonTypeConvertor on String? {
  ReasonType? toReasonType() => this == null
      ? null
      : ReasonType.values.firstWhereOrNull((e) => e.id == this);
}
