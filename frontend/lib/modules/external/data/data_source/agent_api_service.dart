import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/shared/data/models/request/convert_to_user_request.dart';
import 'package:taxzilla_app/modules/external/data/model/request/upsert_agent_request.dart';
import 'package:taxzilla_app/modules/external/data/model/response/agent_response.dart';
import 'package:taxzilla_app/modules/external/data/model/response/upsert_agent_response.dart';
import 'package:taxzilla_app/shared/data/models/response/get_user_data_response.dart';
import 'package:taxzilla_app/shared/data/resources/api_arguments.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

part 'agent_api_service.g.dart';

@RestApi()
abstract class AgentApiService {
  factory AgentApiService(Dio dio,
      {String baseUrl, ParseErrorLogger? errorLogger}) = _AgentApiService;

  @GET(ApiRoutes.agents)
  Future<HttpResponse<GetUserDataResponse>> getAgents({
    @Query(ApiArguments.country) String? countries,
    @Query(ApiArguments.state) String? states,
    @Query(ApiArguments.district) String? districts,
    @Query(ApiArguments.isActive) bool? isActive,
    @Query(ApiArguments.sortBy) String? sortBy,
    @Query(ApiArguments.sortOrder) String? sortOrder,
    @Query(ApiArguments.createdBy) String? createdBy,
    @Query(ApiArguments.referredBy) String? referredBy,
    @Query(ApiArguments.name) String? name,
    @Query(ApiArguments.page) int? page,
    @Query(ApiArguments.limit) int? limit,
  });

  @GET(ApiRoutes.agentWithId)
  Future<HttpResponse<AgentResponse>> getAgentById(@Path() String id);

  @DELETE(ApiRoutes.deactivateAgent)
  Future<HttpResponse<UpsertAgentResponse>> deactivateAgent(@Path() String id);

  @PUT(ApiRoutes.activateAgent)
  Future<HttpResponse<UpsertAgentResponse>> activateAgent(@Path() String id);

  @PUT(ApiRoutes.agentWithId)
  Future<HttpResponse<UpsertAgentResponse>> updateAgent(
    @Path() String id,
    @Body() UpsertAgentRequest agentUpdateDetails,
  );

  @POST(ApiRoutes.agents)
  Future<HttpResponse<UpsertAgentResponse>> createAgent(
    @Body() UpsertAgentRequest agentDetails,
  );

  @POST(ApiRoutes.agentsForUser)
  Future<HttpResponse<UpsertAgentResponse>> createAgentForUser(
    @Body() ConvertToUserRequest request,
  );

  @PUT(ApiRoutes.transferAgent)
  Future<HttpResponse<AgentResponse>> transferAgent(
    @Path() String id,
  );
}
