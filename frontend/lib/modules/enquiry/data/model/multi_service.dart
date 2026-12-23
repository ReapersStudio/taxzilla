import 'package:extension_kit/extension_kit.dart';

class MultiService {
  final String service;
  final String? serviceFor;
  final String? serviceRemark;

  MultiService({
    required this.service,
    required this.serviceFor,
    required this.serviceRemark,
  });

  Map<String, dynamic> toJson() => {
        'service': service,
        if (serviceFor.isNotNullOrBlank) 'serviceFor': serviceFor,
        if (serviceRemark.isNotNullOrBlank) 'serviceRemark': serviceRemark
      };
}
