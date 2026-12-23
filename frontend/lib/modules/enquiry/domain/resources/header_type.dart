import 'package:get/get.dart';

enum HeaderType {
  agent(
    id: 'agent',
    name: 'Agent',
  ),
  client(
    id: 'client',
    name: 'Client Name',
  ),
  ejNo(
    id: 'ej_no',
    name: '     Enquiry Job No',
  ),
  enquiredOn(
    id: 'enquired_on',
    name: 'Enquired On',
  ),
  vertical(
    id: 'vertical',
    name: 'Vertical',
  ),
  service(
    id: 'service',
    name: 'Service',
  ),
  followUp(
    id: 'follow_up',
    name: 'Next Follow Up',
  ),
  status(
    id: 'status',
    name: 'Status',
  ),
  taskStatus(
    id: 'taskStatus',
    name: 'Job Status',
  ),
  assignedTo(
    id: 'assigned_to',
    name: 'Assigned To',
  );

  const HeaderType({
    required this.id,
    required this.name,
  });

  final String id;
  final String name;
}

extension HeaderTypeConvertor on String? {
  HeaderType? get toHeaderType => this == null
      ? null
      : HeaderType.values.firstWhereOrNull((e) => e.name == this);
}
