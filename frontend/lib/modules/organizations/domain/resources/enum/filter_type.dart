enum FilterType {
  any(name: 'Any'),
  active(name: 'Active'),
  deactive(name: 'Deactive');

  const FilterType({
    required this.name,
  });

  final String name;
}
