import 'package:taxzilla_app/modules/services/domain/entities/service.dart';
import 'package:taxzilla_app/modules/services/domain/entities/vertical.dart';

class EnquiryServiceItem {
  Vertical? vertical;
  Service? service;
  String? serviceFor;
  String? serviceRemark;
  int? textfieldIndex;

  EnquiryServiceItem({
    this.service,
    this.serviceFor,
    this.serviceRemark,
    this.textfieldIndex,
    required this.vertical,
  });
}
