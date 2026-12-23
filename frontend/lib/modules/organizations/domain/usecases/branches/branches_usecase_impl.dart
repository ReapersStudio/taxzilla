import 'package:taxzilla_app/modules/organizations/data/model/request/upsert_branch_request.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/address.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/branch.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/contact_number.dart';
import 'package:taxzilla_app/modules/organizations/domain/repositories/branches_repository.dart';
import 'package:taxzilla_app/modules/organizations/domain/usecases/branches/branches_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class BranchesUsecaseImpl implements BranchesUsecase {
  final BranchesRepository _branchesRepository;

  const BranchesUsecaseImpl(this._branchesRepository);

  @override
  Future<DataResponse<List<Branch>>> getBranches({
    List<String>? countries,
    List<String>? states,
    List<String>? districts,
    bool? isActive,
    String? sortOrder,
    String? sortBy,
  }) async {
    return await _branchesRepository.getBranches(
      countries: countries,
      states: states,
      districts: districts,
      isActive: isActive,
      sortOrder: sortOrder,
      sortBy: sortBy,
    );
  }

  @override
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
  }) async {
    UpsertBranchRequest request = UpsertBranchRequest(
      name: name,
      description: description,
      address: Address(
        country: country,
        district: district,
        line1: line1,
        line2: line2,
        pincode: pincode,
        state: state,
        doorNo: doorNo,
        floor: floor,
      ),
      contactNumbers: [
        ContactNumber(
          countryCode: countryCode,
          isPrimary: isPrimary,
          isWhatsApp: isWhatsApp,
          number: number,
        ),
      ],
      email: email,
    );
    return await _branchesRepository.createBranch(request);
  }

  @override
  Future<DataResponse<Branch>> getBranchDetails({required String id}) async {
    return await _branchesRepository.getBranchDetailsWithId(id);
  }

  @override
  Future<DataResponse<Branch>> deactivateBranch({required String id}) async {
    return await _branchesRepository.deactivateBranch(id);
  }

  @override
  Future<DataResponse<Branch>> activateBranch({required String id}) async {
    return await _branchesRepository.activateBranch(id);
  }

  @override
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
  }) async {
    UpsertBranchRequest request = UpsertBranchRequest(
      name: name,
      description: description,
      address: Address(
        doorNo: doorNo,
        floor: floor,
        country: country,
        district: district,
        line1: line1,
        line2: line2,
        pincode: pincode,
        state: state,
      ),
      contactNumbers: [
        ContactNumber(
          countryCode: countryCode,
          isPrimary: isPrimary,
          isWhatsApp: isWhatsApp,
          number: number,
        ),
      ],
      email: email,
    );
    return await _branchesRepository.updateBranch(
      id: id,
      request: request,
    );
  }
}
