enum OnClickType {
  internal(id: 'internal', name: 'Internal'),
  external(id: 'external', name: 'External');

  const OnClickType({
    required this.id,
    required this.name,
  });

  final String id;
  final String name;
}
