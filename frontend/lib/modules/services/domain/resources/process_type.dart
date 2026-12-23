import 'package:collection/collection.dart';

enum ProcessType {
  singleProcess(id: 'single_process', name: 'Single Process'),
  multiProcess(id: 'multi_process', name: 'Multi Process');

  const ProcessType({
    required this.id,
    required this.name,
  });

  final String id;
  final String name;
}

extension ProcessTypeConvertor on String? {
  ProcessType? toProcessType() => this == null
      ? null
      : ProcessType.values
          .firstWhereOrNull((e) => e.id.toLowerCase() == this!.toLowerCase());
}
