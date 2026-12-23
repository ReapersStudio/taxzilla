enum TaskViewType {
  list(name: 'List'),
  board(name: 'Board');

  const TaskViewType({required this.name});

  final String name;
}
