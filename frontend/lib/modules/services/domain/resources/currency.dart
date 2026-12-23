import 'package:get/get.dart';

enum Currency {
  rupees(id: 'rupees', name: 'Rupees'),
  dollars(id: 'dollars', name: 'Dollars');

  const Currency({
    required this.id,
    required this.name,
  });

  final String id;
  final String name;
}

extension CurrencyConverter on String? {
  Currency? toCurrency() => this == null
      ? null
      : Currency.values.firstWhereOrNull((e) => e.id == this);
}
