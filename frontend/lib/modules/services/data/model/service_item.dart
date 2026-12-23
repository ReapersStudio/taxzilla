import 'package:taxzilla_app/modules/services/domain/entities/service.dart';
import 'package:taxzilla_app/modules/services/domain/entities/vertical.dart';

class ServiceItem {
  Vertical? vertical;
  Service? service;
  int? textfieldIndex;

  ServiceItem({
    this.service,
    this.textfieldIndex,
    required this.vertical,
  });
}
