import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/branch.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'get_branches_response.g.dart';

@JsonSerializable()
class GetBranchesResponse extends DataResponse<List<Branch>> {
  GetBranchesResponse({
    super.message,
    super.data,
  });

  factory GetBranchesResponse.fromJson(Map<String, dynamic> json) =>
      _$GetBranchesResponseFromJson(json);
}
