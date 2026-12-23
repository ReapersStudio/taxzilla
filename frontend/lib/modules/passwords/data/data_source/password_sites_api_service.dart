import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/modules/passwords/data/model/request/upsert_password_site_request.dart';
import 'package:taxzilla_app/modules/passwords/data/model/response/get_password_sites_response.dart';
import 'package:taxzilla_app/modules/passwords/data/model/response/password_site_response.dart';
import 'package:taxzilla_app/shared/data/resources/api_arguments.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

part 'password_sites_api_service.g.dart';

@RestApi()
abstract class PasswordSitesApiService {
  factory PasswordSitesApiService(Dio dio,
      {String baseUrl,
      ParseErrorLogger? errorLogger}) = _PasswordSitesApiService;

  @GET(ApiRoutes.passwordSites)
  Future<HttpResponse<GetPasswordSitesResponse>> getPasswordSites({
    @Query(ApiArguments.isActive) bool? isActive,
    @Query(ApiArguments.sortBy) String? sortBy,
    @Query(ApiArguments.sortOrder) String? sortOrder,
    @Query(ApiArguments.page) int? page,
    @Query(ApiArguments.limit) int? limit,
  });

  @GET(ApiRoutes.passwordSiteWithId)
  Future<HttpResponse<PasswordSiteResponse>> getPasswordSiteDetailsById(
    @Path() String id,
  );

  @DELETE(ApiRoutes.deactivatePasswordSite)
  Future<HttpResponse<PasswordSiteResponse>> deactivatePasswordSite(
    @Path() String id,
  );

  @PATCH(ApiRoutes.activatePasswordSite)
  Future<HttpResponse<PasswordSiteResponse>> activatePasswordSite(
    @Path() String id,
  );

  @PATCH(ApiRoutes.passwordSiteWithId)
  Future<HttpResponse<PasswordSiteResponse>> updatePasswordSite(
    @Path() String id,
    @Body() UpsertPasswordSiteRequest request,
  );

  @POST(ApiRoutes.passwordSites)
  Future<HttpResponse<PasswordSiteResponse>> createPasswordSite(
    @Body() UpsertPasswordSiteRequest request,
  );
}
