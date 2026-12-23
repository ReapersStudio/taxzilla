import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/department.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
part 'get_departments_response.g.dart';

@JsonSerializable()
class GetDepartmentsResponse extends DataResponse<List<Department>> {
  GetDepartmentsResponse({
    super.message,
    super.data,
  });

  factory GetDepartmentsResponse.fromJson(Map<String, dynamic> json) =>
      _$GetDepartmentsResponseFromJson(json);
}
