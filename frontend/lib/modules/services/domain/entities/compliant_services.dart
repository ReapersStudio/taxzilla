import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/services/domain/entities/service.dart';
import 'package:taxzilla_app/shared/domain/entities/base_user.dart';

part 'compliant_services.g.dart';

@JsonSerializable()
class CompliantServices {
  List<Service>? services;
  BaseUser? updatedBy;
  DateTime? updatedOn;

  CompliantServices({this.services, this.updatedBy, this.updatedOn});

  factory CompliantServices.fromJson(Map<String, dynamic> json) =>
      _$CompliantServicesFromJson(json);
}
