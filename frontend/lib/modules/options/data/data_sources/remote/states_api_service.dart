import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/modules/options/data/model/request/upsert_state_request.dart';
import 'package:taxzilla_app/modules/options/data/model/response/states/get_states_response.dart';
import 'package:taxzilla_app/modules/options/data/model/response/states/states_response.dart';
import 'package:taxzilla_app/shared/data/resources/api_arguments.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';
part 'states_api_service.g.dart';

@RestApi()
abstract class StatesApiService {
  factory StatesApiService(Dio dio,
      {String baseUrl, ParseErrorLogger? errorLogger}) = _StatesApiService;

  @GET(ApiRoutes.states)
  Future<HttpResponse<GetStatesResponse>> getStates({
    @Query(ApiArguments.country) String? countries,
    @Query(ApiArguments.isActive) bool? isActive,
    @Query(ApiArguments.sortBy) String? sortBy,
    @Query(ApiArguments.sortOrder) String? sortOrder,
  });

  @GET(ApiRoutes.statesWithId)
  Future<HttpResponse<StatesResponse>> getStatesById(
    @Path() String id,
  );

  @DELETE(ApiRoutes.deactivateState)
  Future<HttpResponse<StatesResponse>> deactivateState(@Path() String id);

  @PUT(ApiRoutes.activateState)
  Future<HttpResponse<StatesResponse>> activateState(@Path() String id);

  @PUT(ApiRoutes.statesWithId)
  Future<HttpResponse<StatesResponse>> updateState(
    @Path() String id,
    @Body() UpsertStateRequest stateUpdateDetails,
  );

  @POST(ApiRoutes.states)
  Future<HttpResponse<StatesResponse>> createState(
    @Body() UpsertStateRequest stateUpdateDetails,
  );
}
