enum SortBy {
  nameBy(name: 'Name', id: 'name'),
  followup(name: 'Follow Up Date', id: 'followup'),
  createdAt(name: 'Recently Created', id: 'createdAt'),
  updatedAt(name: 'Recently Updated', id: 'updatedAt');

  const SortBy({
    required this.name,
    required this.id,
  });

  final String name;
  final String id;
}

List<SortBy> get sortByListWithFollowUp =>
    SortBy.values.where((e) => e != SortBy.nameBy).toList();

List<SortBy> get sortByList =>
    SortBy.values.where((e) => e != SortBy.followup).toList();
