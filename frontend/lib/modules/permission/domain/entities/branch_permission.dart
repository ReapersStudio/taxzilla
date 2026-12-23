import 'package:json_annotation/json_annotation.dart';

part 'branch_permission.g.dart';

@JsonSerializable()
class BranchPermission {
  bool? access;
  bool? createBranch;
  bool? viewBranches;
  bool? editBranch;
  bool? deactivateBranch;
  bool? activateBranch;

  BranchPermission({
    this.access,
    this.createBranch,
    this.viewBranches,
    this.editBranch,
    this.deactivateBranch,
    this.activateBranch,
  });

  factory BranchPermission.fromJson(Map<String, dynamic> json) =>
      _$BranchPermissionFromJson(json);
}
