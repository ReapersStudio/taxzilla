import 'package:get/get.dart';

enum RowsPerPage {
  ten(id: '10', value: 10),
  twentyFive(id: '25', value: 25),
  fifty(id: '50', value: 50),
  hundred(id: '100', value: 100),
  twoFifty(id: '250', value: 250),
  fiveHundred(id: '500', value: 500),
  thousand(id: '1000', value: 1000);

  const RowsPerPage({
    required this.id,
    required this.value,
  });

  final String id;
  final int value;
}

extension RowsPerPageConvertor on String? {
  RowsPerPage? toRowsPerPage() =>
      RowsPerPage.values.firstWhereOrNull((e) => e.id == this);
}
