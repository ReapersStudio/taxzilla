import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/modules/organizations/data/model/request/upsert_branch_request.dart';
import 'package:taxzilla_app/modules/organizations/data/model/response/branches/branch_response.dart';
import 'package:taxzilla_app/modules/organizations/data/model/response/branches/get_branches_response.dart';
import 'package:taxzilla_app/shared/data/resources/api_arguments.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

part 'branch_api_service.g.dart';

@RestApi()
abstract class BranchApiService {
  factory BranchApiService(Dio dio,
      {String baseUrl, ParseErrorLogger? errorLogger}) = _BranchApiService;

  @GET(ApiRoutes.branch)
  Future<HttpResponse<GetBranchesResponse>> getBranches({
    @Query(ApiArguments.country) String? countries,
    @Query(ApiArguments.state) String? states,
    @Query(ApiArguments.district) String? districts,
    @Query(ApiArguments.isActive) bool? isActive,
    @Query(ApiArguments.sortBy) String? sortBy,
    @Query(ApiArguments.sortOrder) String? sortOrder,
  });

  @GET(ApiRoutes.branchWithId)
  Future<HttpResponse<BranchResponse>> getBranchById(
    @Path() String id,
  );

  @PUT(ApiRoutes.activateBranch)
  Future<HttpResponse<BranchResponse>> activateBranch(@Path() String id);

  @DELETE(ApiRoutes.deactivateBranch)
  Future<HttpResponse<BranchResponse>> deactivateBranch(@Path() String id);

  @POST(ApiRoutes.branch)
  Future<HttpResponse<BranchResponse>> createBranches(
    @Field(ApiArguments.name) String name,
    @Field(ApiArguments.description) String description,
    @Field(ApiArguments.address) Map<String, dynamic> address,
    @Field(ApiArguments.contactNumbers)
    List<Map<String, dynamic>> contactNumbers,
    @Field(ApiArguments.email) String email,
  );

  @PUT(ApiRoutes.branchWithId)
  Future<HttpResponse<BranchResponse>> updateBranch(
    @Path() String id,
    @Body() UpsertBranchRequest updateDetails,
  );
}
