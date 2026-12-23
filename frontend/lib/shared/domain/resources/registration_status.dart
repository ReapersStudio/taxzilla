import 'package:collection/collection.dart';

enum RegistrationStatus {
  approved(id: 'approved', name: 'Approved'),
  pending(id: 'pending', name: 'Pending'),
  rejected(id: 'rejected', name: 'Rejected');

  const RegistrationStatus({
    required this.id,
    required this.name,
  });

  final String name;
  final String id;
}

extension RegistrationStatusConverter on String? {
  RegistrationStatus? get toRegistrationStatus =>
      RegistrationStatus.values.firstWhereOrNull((e) => e.id == this);
}

extension RegistrationStatusExtension on RegistrationStatus? {
  bool get isPending => this == RegistrationStatus.pending;
}
