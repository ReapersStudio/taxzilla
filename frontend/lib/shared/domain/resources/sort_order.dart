enum SortOrder {
  asc(name: 'Ascending', id: 'asc '),
  desc(name: 'Descending', id: 'desc');

  const SortOrder({
    required this.name,
    required this.id,
  });

  final String name;
  final String id;
}
