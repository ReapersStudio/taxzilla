import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/modules/client/data/model/request/convert_to_client_request.dart';
import 'package:taxzilla_app/modules/client/data/model/request/create_client_request.dart';
import 'package:taxzilla_app/modules/client/data/model/request/update_client_request.dart';
import 'package:taxzilla_app/modules/client/data/model/response/client/client_response.dart';
import 'package:taxzilla_app/modules/client/data/model/response/client/get_accounts_of_client_response.dart';
import 'package:taxzilla_app/modules/client/data/model/response/client/upsert_client_response.dart';
import 'package:taxzilla_app/shared/data/models/response/get_user_data_response.dart';
import 'package:taxzilla_app/shared/data/models/response/message_response.dart';
import 'package:taxzilla_app/shared/data/resources/api_arguments.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

part 'clients_api_service.g.dart';

@RestApi()
abstract class ClientsApiService {
  factory ClientsApiService(Dio dio,
      {String baseUrl, ParseErrorLogger? errorLogger}) = _ClientsApiService;

  @GET(ApiRoutes.clients)
  Future<HttpResponse<GetUserDataResponse>> getClients({
    @Query(ApiArguments.country) String? countries,
    @Query(ApiArguments.state) String? states,
    @Query(ApiArguments.district) String? districts,
    @Query(ApiArguments.isActive) bool? isActive,
    @Query(ApiArguments.sortBy) String? sortBy,
    @Query(ApiArguments.sortOrder) String? sortOrder,
    @Query(ApiArguments.createdBy) String? createdBy,
    @Query(ApiArguments.referredBy) String? referredBy,
    @Query(ApiArguments.cro) String? cro,
    @Query(ApiArguments.agent) String? agents,
    @Query(ApiArguments.name) String? name,
    @Query(ApiArguments.page) int? page,
    @Query(ApiArguments.limit) int? limit,
  });

  @GET(ApiRoutes.clientsWithId)
  Future<HttpResponse<ClientResponse>> getClientById(@Path() String id);

  @DELETE(ApiRoutes.deactivateClient)
  Future<HttpResponse<UpsertClientResponse>> deactivateClient(
      @Path() String id);

  @PUT(ApiRoutes.activateClient)
  Future<HttpResponse<UpsertClientResponse>> activateClient(@Path() String id);

  @PUT(ApiRoutes.clientsWithId)
  Future<HttpResponse<UpsertClientResponse>> updateClient(
    @Path() String id,
    @Body() UpdateClientRequest clientDetails,
  );

  @POST(ApiRoutes.clients)
  Future<HttpResponse<MessageResponse>> createClient(
      @Body() CreateClientRequest clientDetails);

  @GET(ApiRoutes.accountsOfClient)
  Future<HttpResponse<GetAccountsOfClientResponse>> getAccountsOfClient(
      @Path() String id);

  @POST(ApiRoutes.clientsForUser)
  Future<HttpResponse<MessageResponse>> createClientForUser(
    @Body() ConvertToClientRequest request,
  );
}
