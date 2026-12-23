import 'package:get/get.dart';

enum TaskHeaderType {
  taskNo(
    id: 'task_no',
    name: 'Task No',
  ),
  task(
    id: 'task',
    name: 'Task Name',
  ),
  date(
    id: 'date',
    name: 'Due Date',
  ),
  taskStatus(
    id: 'status',
    name: 'Task Status',
  ),
  assignedTo(
    id: 'assigned_to',
    name: 'Assigned To',
  ),
  reportTo(
    id: 'report_to',
    name: 'Report To',
  );

  const TaskHeaderType({
    required this.id,
    required this.name,
  });

  final String id;
  final String name;
}

extension TaskHeaderTypeConvertor on String? {
  TaskHeaderType? get toTaskHeaderType => this == null
      ? null
      : TaskHeaderType.values.firstWhereOrNull((e) => e.name == this);
}
