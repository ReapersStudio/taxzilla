import 'package:get/get.dart';

enum CoreBusiness {
  manufacturer(id: 'manufacturer', name: 'Manufacturer'),
  trader(id: 'trader', name: 'Trader'),
  serviceProvider(id: 'serviceProvider', name: 'Service Provider');

  const CoreBusiness({required this.id, required this.name});

  final String id;
  final String name;
}

extension CoreBusinessConverter on String? {
  CoreBusiness? toCoreBusiness() =>
      CoreBusiness.values.firstWhereOrNull((e) => e.id == this);
}
