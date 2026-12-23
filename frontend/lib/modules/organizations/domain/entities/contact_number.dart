import 'package:json_annotation/json_annotation.dart';

part 'contact_number.g.dart';

@JsonSerializable(createToJson: true)
class ContactNumber {
  final int? countryCode;
  final int? number;
  final bool? isPrimary;
  final bool? isWhatsApp;
  @JsonKey(name: '_id')
  final String? id;

  const ContactNumber({
    this.countryCode,
    this.number,
    this.isPrimary,
    this.isWhatsApp,
    this.id,
  });

  factory ContactNumber.fromJson(Map<String, dynamic> json) =>
      _$ContactNumberFromJson(json);

  Map<String, dynamic> toJson() => _$ContactNumberToJson(this);
}
