import 'package:collection/collection.dart';

enum WeekDays {
  sunday(id: 1, name: 'Sun'),
  monday(id: 2, name: 'Mon'),
  tuesday(id: 3, name: 'Tue'),
  wednesday(id: 4, name: 'Wed'),
  thursday(id: 5, name: 'Thur'),
  friday(id: 6, name: 'Fri'),
  saturday(id: 7, name: 'Sat');

  const WeekDays({
    required this.id,
    required this.name,
  });

  final int id;
  final String name;
}

extension WeekDaysConvertor on int? {
  WeekDays? toWeekDays() => this == null
      ? null
      : WeekDays.values.firstWhereOrNull((e) => e.id == this);
}
