import 'package:taxzilla_app/modules/services/data/model/request/service/process_request.dart';
import 'package:taxzilla_app/modules/services/domain/entities/recur_at.dart';
import 'package:taxzilla_app/modules/services/domain/entities/recur_period.dart';

class UpsertServiceRequest {
  String name;
  String? description;
  ProcessRequest? process;
  String? repeatType;
  RecurAt? recurAt;
  RecurPeriod? recurPeriod;
  String vertical;
  List<String>? sites;
  List<String>? compliantServices;

  UpsertServiceRequest({
    required this.name,
    required this.vertical,
    this.description,
    this.repeatType,
    this.recurAt,
    this.recurPeriod,
    this.process,
    this.sites,
    this.compliantServices,
  });

  Map<String, dynamic> toJson() => {
        'name': name,
        'vertical': vertical,
        if (description != null) 'description': description,
        if (repeatType != null) 'repeatType': repeatType,
        if (recurAt != null) 'recurAt': recurAt!.toJson(),
        if (recurPeriod != null) 'recurPeriod': recurPeriod!.toJson(),
        if (process != null) 'process': process!.toJson(),
        if (sites != null) 'sites': sites,
        if (compliantServices != null)
          'compliantServices': {'services': compliantServices},
      };
}
