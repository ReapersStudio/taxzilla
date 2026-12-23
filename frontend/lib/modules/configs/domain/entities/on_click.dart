import 'package:json_annotation/json_annotation.dart';

part 'on_click.g.dart';

@JsonSerializable(createToJson: true)
class OnClick {
  String? type;
  String? value;

  OnClick({this.type, this.value});

  factory OnClick.fromJson(Map<String, dynamic> json) =>
      _$OnClickFromJson(json);

  Map<String, dynamic> toJson() => _$OnClickToJson(this);
}
