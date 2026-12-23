import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/shared/domain/entities/user_data.dart';

part 'users_data.g.dart';

@JsonSerializable()
class UsersData {
  List<UserData>? items;
  int? total;
  int? page;
  int? limit;

  UsersData({this.items, this.total, this.page, this.limit});

  factory UsersData.fromJson(Map<String, dynamic> json) =>
      _$UsersDataFromJson(json);
}
