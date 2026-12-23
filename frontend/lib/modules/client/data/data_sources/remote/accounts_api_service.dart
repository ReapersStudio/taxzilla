import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/modules/client/data/model/request/upsert_account_request.dart';
import 'package:taxzilla_app/modules/client/data/model/response/account/account_response.dart';
import 'package:taxzilla_app/modules/client/data/model/response/account/get_accounts_response.dart';
import 'package:taxzilla_app/shared/data/resources/api_arguments.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

part 'accounts_api_service.g.dart';

@RestApi()
abstract class AccountsApiService {
  factory AccountsApiService(Dio dio,
      {String baseUrl, ParseErrorLogger? errorLogger}) = _AccountsApiService;

  @GET(ApiRoutes.accounts)
  Future<HttpResponse<GetAccountsResponse>> getAccounts({
    @Query(ApiArguments.accountType) String? accountType,
    @Query(ApiArguments.agent) String? agent,
    @Query(ApiArguments.branch) String? branch,
    @Query(ApiArguments.client) String? client,
    @Query(ApiArguments.coreBusiness) String? coreBusiness,
    @Query(ApiArguments.cro) String? cro,
    @Query(ApiArguments.employeeCountFrom) int? employeeCountFrom,
    @Query(ApiArguments.employeeCountTo) int? employeeCountTo,
    @Query(ApiArguments.entityType) String? entityType,
    @Query(ApiArguments.industry) String? industry,
    @Query(ApiArguments.incorporationDateFrom) String? incorporationDateFrom,
    @Query(ApiArguments.incorporationDateTo) String? incorporationDateTo,
    @Query(ApiArguments.isActive) bool? isActive,
    @Query(ApiArguments.managedBy) String? managedBy,
    @Query(ApiArguments.managedUntilFrom) String? managedUntilFrom,
    @Query(ApiArguments.managedUntilTo) String? managedUntilTo,
    @Query(ApiArguments.name) String? name,
    @Query(ApiArguments.subIndustry) String? subIndustry,
    @Query(ApiArguments.turnoverFrom) int? turnoverFrom,
    @Query(ApiArguments.turnoverTo) int? turnoverTo,
    @Query(ApiArguments.sortBy) String? sortBy,
    @Query(ApiArguments.sortOrder) String? sortOrder,
    @Query(ApiArguments.page) int? page,
    @Query(ApiArguments.limit) int? limit,
  });

  @GET(ApiRoutes.accountsWithId)
  Future<HttpResponse<AccountResponse>> getAccountById(@Path() String id);

  @DELETE(ApiRoutes.deactivateAccount)
  Future<HttpResponse<AccountResponse>> deactivateAccount(@Path() String id);

  @PUT(ApiRoutes.activateAccount)
  Future<HttpResponse<AccountResponse>> activateAccount(@Path() String id);

  @PUT(ApiRoutes.accountsWithId)
  Future<HttpResponse<AccountResponse>> updateAccount(
    @Path() String id,
    @Body() UpsertAccountRequest accountDetails,
  );

  @POST(ApiRoutes.accounts)
  Future<HttpResponse<AccountResponse>> createAccount(
      @Body() UpsertAccountRequest accountDetails);
}
