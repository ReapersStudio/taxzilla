import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/passwords/domain/entities/password_site.dart';
import 'package:taxzilla_app/modules/services/domain/entities/compliant_services.dart';
import 'package:taxzilla_app/modules/services/domain/entities/process.dart';
import 'package:taxzilla_app/modules/services/domain/entities/recur_at.dart';
import 'package:taxzilla_app/modules/services/domain/entities/recur_period.dart';
import 'package:taxzilla_app/modules/services/domain/entities/service_pricing.dart';
import 'package:taxzilla_app/modules/services/domain/entities/vertical.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';

part 'service.g.dart';

@JsonSerializable(createToJson: true)
class Service {
  @JsonKey(name: '_id')
  String id;
  String? name;
  CompliantServices? compliantServices;
  String? createdBy;
  String? description;
  List<PasswordSite>? sites;
  ServicePricing? pricing;
  bool? isActive;
  bool? isApproved;
  Vertical? vertical;
  String? repeatType;
  String? serviceFor;
  RecurAt? recurAt;
  RecurPeriod? recurPeriod;
  String? dueDateType;
  Process? process;
  DateTime? createdAt;
  DateTime? updatedAt;

  Service({
    required this.id,
    this.name,
    this.description,
    this.pricing,
    this.isActive,
    this.isApproved,
    this.createdAt,
    this.updatedAt,
    this.vertical,
    this.dueDateType,
    this.recurAt,
    this.serviceFor,
    this.repeatType,
    this.process,
    this.sites,
    this.recurPeriod,
    this.compliantServices,
    this.createdBy,
  });

  factory Service.fromJson(Map<String, dynamic> json) =>
      _$ServiceFromJson(json);

  Map<String, dynamic> toJson() => _$ServiceToJson(this);

  LabeledDropdownValue toLabeledDropdownValue() =>
      LabeledDropdownValue(id: id, name: name);
}
