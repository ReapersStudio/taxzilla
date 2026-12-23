import 'package:json_annotation/json_annotation.dart';

part 'address.g.dart';

@JsonSerializable(createToJson: true)
class Address {
  String? line1;
  String? line2;
  String? doorNo;
  String? floor;
  String? landMark;
  String? district;
  String? state;
  String? country;
  int? pincode;
  @JsonKey(name: '_id')
  String? id;

  Address({
    this.line1,
    this.line2,
    this.doorNo,
    this.floor,
    this.landMark,
    this.district,
    this.state,
    this.country,
    this.pincode,
    this.id,
  });

  factory Address.fromJson(Map<String, dynamic> json) =>
      _$AddressFromJson(json);

  Map<String, dynamic> toJson() => _$AddressToJson(this);

  String formatAddress() {
    List<String> parts = [];

    if (doorNo != null && floor != null) {
      parts.add('No.: $doorNo, $floor');
    } else if (doorNo != null) {
      parts.add('No.: $doorNo');
    } else if (floor != null) {
      parts.add('$floor');
    }

    if (line1 != null) {
      parts.add(line1!);
    }

    if (line2 != null) {
      parts.add(line2!);
    }

    // if (landMark != null) {
    //   parts.add(landMark!);
    // }

    if (district != null && pincode != null) {
      parts.add('$district - $pincode');
    } else if (district != null) {
      parts.add(district!);
    }

    if (state != null) {
      parts.add(state!);
    }

    if (country != null) {
      parts.add('${country!}.');
    }

    return parts.join(',\n');
  }
}
