import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';

class CroBasedAssignToList {
  final int processIndex;
  final int? croIndex;
  final FilterUserData? cro;
  final FilterUserData? pro;

  CroBasedAssignToList({
    required this.processIndex,
    this.croIndex,
    this.cro,
    this.pro,
  });
}
