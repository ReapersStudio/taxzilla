class FilterValues {
  List<String>? countries;
  List<String>? states;
  List<String>? districts;
  List<String>? createdBy;
  List<String>? referredBy;
  List<String>? cro;
  bool? isActive;
  String? sortOrder;
  String? sortBy;

  FilterValues({
    this.countries,
    this.createdBy,
    this.cro,
    this.districts,
    this.isActive,
    this.referredBy,
    this.sortBy,
    this.sortOrder,
    this.states,
  });
}
