import 'package:get/get.dart';

enum JobHeaderType {
  agent(
    id: 'agent',
    name: 'Agent',
  ),
  jobNo(
    id: 'job_no',
    name: 'Job.No',
  ),
  client(
    id: 'client',
    name: 'Client Name',
  ),
  createdAt(
    id: 'createdAt',
    name: 'Created Date',
  ),
  dueDate(
    id: 'due_date',
    name: 'Due / Expiry Date',
  ),
  vertical(
    id: 'vertical',
    name: 'Vertical',
  ),
  service(
    id: 'service',
    name: 'Service',
  ),
  status(
    id: 'status',
    name: 'Job Status',
  ),
  assignedTo(
    id: 'assigned_to',
    name: 'Assigned To',
  ),
  pro(
    id: 'pro',
    name: 'PRO',
  ),
  cancelInfo(
    id: 'cancel_info',
    name: 'Cancel Info',
  ),
  cancelReason(
    id: 'cancel_reason',
    name: 'Cancel Reason',
  ),
  cro(
    id: 'cro',
    name: 'CRO',
  ),
  documentStatus(
    id: 'document_status',
    name: 'Document Status',
  ),
  paymentStatus(
    id: 'payment_status',
    name: 'Payment Status',
  ),
  canRecur(
    id: 'can_recur',
    name: 'Can Recur',
  ),
  recurStatus(
    id: 'recur_status',
    name: 'Recur Status',
  ),
  nextOccurrence(
    id: 'next_occurrence',
    name: 'Next Occurrence',
  ),
  nextOccurrenceDueAt(
    id: 'next_occurrence_due_at',
    name: 'Next Occurrence Due At',
  ),
  isCancelled(
    id: 'is_cancelled',
    name: 'Is Cancelled',
  );

  const JobHeaderType({
    required this.id,
    required this.name,
  });

  final String id;
  final String name;
}

extension JobHeaderTypeConvertor on String? {
  JobHeaderType? get toJobHeaderType => this == null
      ? null
      : JobHeaderType.values.firstWhereOrNull((e) => e.name == this);
}
