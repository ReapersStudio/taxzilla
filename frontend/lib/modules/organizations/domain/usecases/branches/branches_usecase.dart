import 'package:taxzilla_app/modules/organizations/domain/entities/branch.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class BranchesUsecase {
  Future<DataResponse<List<Branch>>> getBranches({
    List<String>? countries,
    List<String>? states,
    List<String>? districts,
    bool? isActive,
    String? sortOrder,
    String? sortBy,
  });

  Future<DataResponse<Branch>> getBranchDetails({required String id});

  Future<DataResponse<Branch>> deactivateBranch({required String id});

  Future<DataResponse<Branch>> activateBranch({required String id});

  Future<DataResponse<Branch>> updateBranch({
    required String id,
    required String name,
    required String description,
    required String line1,
    required String line2,
    required String district,
    required String state,
    required String country,
    required int pincode,
    required int countryCode,
    required int number,
    required bool isPrimary,
    required bool isWhatsApp,
    required String email,
    required String doorNo,
    String? floor,
  });

  Future<DataResponse<Branch>> createBranch({
    required String name,
    required String description,
    required String doorNo,
    required String floor,
    required String line1,
    required String line2,
    required String district,
    required String state,
    required String country,
    required int pincode,
    required int countryCode,
    required int number,
    required bool isPrimary,
    required bool isWhatsApp,
    required String email,
  });
}
