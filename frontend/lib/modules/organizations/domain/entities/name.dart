import 'package:extension_kit/extension_kit.dart';
import 'package:json_annotation/json_annotation.dart';

part 'name.g.dart';

@JsonSerializable(createToJson: true)
class Name {
  final String? first;
  final String? middle;
  final String? last;

  const Name({
    this.first,
    this.middle,
    this.last,
  });

  factory Name.fromJson(Map<String, dynamic> json) => _$NameFromJson(json);

  Map<String, dynamic> toJson() => _$NameToJson(this);
}

extension NameConverter on Name? {
  String get fullName => this == null
      ? ''
      : '${this!.first ?? ''}${this!.middle.isNotNullOrEmpty ? ' ${this!.middle!}' : ''} ${this!.last ?? ''}'
          .trim();
}

extension NameFromStringConverter on String? {
  Name? get toName {
    if (this == null) return null;

    String name = toString();
    List<String> list = name.split(' ');

    if (list.isEmpty) return null;

    if (list.length == 3) {
      return Name(first: list[0], middle: list[1], last: list[2]);
    }

    if (list.length > 1) {
      return Name(first: list[0], last: list[1]);
    }
    return Name(first: list[0]);
  }
}
