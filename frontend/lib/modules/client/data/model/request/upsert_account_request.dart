import 'package:extension_kit/extension_kit.dart';
import 'package:taxzilla_app/modules/client/domain/resource/enum/core_business.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/contact_number.dart';

class UpsertAccountRequest {
  int? aadharNo;
  String accountType;
  String? agent;
  String? branch;
  String? cinNo;
  String? clientId;
  List<ContactNumber> contactNumbers;
  List<CoreBusiness>? coreBusiness;
  String? cro;
  String? entityType;
  int? employeeCount;
  DateTime? incorporationDate;
  String? industry;
  String name;
  String? panNo;
  String? primaryEmail;
  String? subIndustry;
  int? turnOver;

  UpsertAccountRequest({
    this.aadharNo,
    required this.accountType,
    required this.contactNumbers,
    this.cinNo,
    this.clientId,
    this.employeeCount,
    this.entityType,
    this.incorporationDate,
    this.industry,
    required this.name,
    this.panNo,
    this.primaryEmail,
    this.subIndustry,
    this.turnOver,
    this.agent,
    this.cro,
    this.branch,
    this.coreBusiness,
  });

  Map<String, dynamic> toJson() => {
        'accountType': accountType,
        'contactNumbers': contactNumbers.map((e) => e.toJson()).toList(),
        'name': name,
        if (aadharNo != null) 'aadharNo': aadharNo,
        if (coreBusiness.isNotNullOrEmpty())
          'coreBusiness': coreBusiness!.map((e) => e.id).toList(),
        if (cinNo != null) 'cinNo': cinNo,
        if (clientId != null) 'clientId': clientId,
        if (employeeCount != null) 'employeeCount': employeeCount,
        if (entityType != null) 'entityType': entityType,
        if (incorporationDate != null)
          'incorporationDate': incorporationDate?.toLocal().toIso8601String(),
        if (industry != null) 'industry': industry,
        if (panNo != null) 'panNo': panNo,
        if (primaryEmail != null) 'primaryEmail': primaryEmail,
        if (subIndustry != null) 'subIndustry': subIndustry,
        if (turnOver != null) 'turnOver': turnOver,
        if (agent != null) 'agent': agent,
        if (cro != null) 'cro': cro,
        if (branch != null) 'branch': branch,
      };
}
