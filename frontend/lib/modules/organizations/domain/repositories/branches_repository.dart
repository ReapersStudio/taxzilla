import 'package:taxzilla_app/modules/organizations/data/model/request/upsert_branch_request.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/branch.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class BranchesRepository {
  Future<DataResponse<List<Branch>>> getBranches({
    List<String>? countries,
    List<String>? states,
    List<String>? districts,
    bool? isActive,
    String? sortOrder,
    String? sortBy,
  });

  Future<DataResponse<Branch>> createBranch(
    UpsertBranchRequest request,
  );

  Future<DataResponse<Branch>> getBranchDetailsWithId(String id);

  Future<DataResponse<Branch>> deactivateBranch(String id);

  Future<DataResponse<Branch>> activateBranch(String id);

  Future<DataResponse<Branch>> updateBranch(
      {required String id, required UpsertBranchRequest request});
}
