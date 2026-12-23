enum Gender {
  male(name: 'Male'),
  female(name: 'Female'),
  others(name: 'Others');

  const Gender({
    required this.name,
  });

  final String name;
}

extension GenderConvertor on String? {
  Gender? toGender() =>
      this == null ? null : Gender.values.firstWhere((e) => e.name == this);
}
