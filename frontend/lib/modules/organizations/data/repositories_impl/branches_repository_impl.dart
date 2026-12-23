import 'package:dio/dio.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:taxzilla_app/modules/organizations/data/data_sources/remote/branch_api_service.dart';
import 'package:taxzilla_app/modules/organizations/data/model/request/upsert_branch_request.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/branch.dart';
import 'package:taxzilla_app/modules/organizations/domain/repositories/branches_repository.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class BranchesRepositoryImpl implements BranchesRepository {
  final BranchApiService _branchApiService;
  const BranchesRepositoryImpl(this._branchApiService);

  // Get Branches
  @override
  Future<DataResponse<List<Branch>>> getBranches({
    List<String>? countries,
    List<String>? states,
    List<String>? districts,
    bool? isActive,
    String? sortOrder,
    String? sortBy,
  }) async {
    try {
      final result = await _branchApiService.getBranches(
        isActive: isActive,
        sortOrder: sortOrder,
        sortBy: sortBy,
        countries: countries.isNullOrEmpty() ? null : countries?.join(','),
        states: states.isNullOrEmpty() ? null : states?.join(','),
        districts: districts.isNullOrEmpty() ? null : districts?.join(','),
      );
      return DataResponse.fromHttpResponse(result);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  // Create Branch
  @override
  Future<DataResponse<Branch>> createBranch(
    UpsertBranchRequest request,
  ) async {
    try {
      final result = await _branchApiService.createBranches(
          request.name,
          request.description,
          request.address.toJson(),
          request.contactNumbers.map((e) => e.toJson()).toList(),
          request.email);

      return DataResponse.fromHttpResponse(result);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Branch>> getBranchDetailsWithId(String id) async {
    try {
      final result = await _branchApiService.getBranchById(id);

      return DataResponse.fromHttpResponse(result);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Branch>> activateBranch(String id) async {
    try {
      final result = await _branchApiService.activateBranch(id);
      return DataResponse.fromHttpResponse(result);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Branch>> deactivateBranch(String id) async {
    try {
      final result = await _branchApiService.deactivateBranch(id);
      return DataResponse.fromHttpResponse(result);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Branch>> updateBranch(
      {required String id, required UpsertBranchRequest request}) async {
    try {
      final result = await _branchApiService.updateBranch(id, request);

      return DataResponse.fromHttpResponse(result);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }
}
