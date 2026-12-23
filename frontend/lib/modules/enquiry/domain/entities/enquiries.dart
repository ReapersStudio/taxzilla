import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/enquiry/domain/entities/enquiry.dart';

part 'enquiries.g.dart';

@JsonSerializable()
class Enquiries {
  List<Enquiry>? items;
  int? total;
  int? page;
  int? limit;

  Enquiries({this.items, this.total, this.page, this.limit});

  factory Enquiries.fromJson(Map<String, dynamic> json) =>
      _$EnquiriesFromJson(json);
}
