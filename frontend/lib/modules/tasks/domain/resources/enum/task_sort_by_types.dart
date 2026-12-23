enum TaskSortByTypes {
  taskName(
    id: 'name',
    name: 'name',
  ),
  createdAt(
    id: 'createdAt',
    name: 'createdAt',
  ),
  updatedAt(
    id: 'updatedAt',
    name: 'updatedAt',
  ),
  dueAt(
    id: 'dueAt',
    name: 'dueAt',
  ),
  status(
    id: 'status',
    name: 'status',
  ),
  assignedTo(
    id: 'assignedTo.name.first',
    name: 'assignedTo.name.first',
  ),
  reportingTo(
    id: 'reportingTo.name.first',
    name: 'reportingTo.name.first',
  ),
  taskId(
    id: 'taskId',
    name: 'taskId',
  );

  const TaskSortByTypes({
    required this.name,
    required this.id,
  });

  final String name;
  final String id;
}
