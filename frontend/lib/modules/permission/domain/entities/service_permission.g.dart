// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_permission.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ServicePermission _$ServicePermissionFromJson(Map<String, dynamic> json) =>
    ServicePermission(
      access: json['access'] as bool?,
      createService: json['createService'] as bool?,
      viewServices: json['viewServices'] as bool?,
      editService: json['editService'] as bool?,
      approveService: json['approveService'] as bool?,
      deactivateService: json['deactivateService'] as bool?,
      activateService: json['activateService'] as bool?,
    );
