import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/modules/options/data/model/request/upsert_doc_type_request.dart';
import 'package:taxzilla_app/modules/options/data/model/response/doc_type/doc_type_response.dart';
import 'package:taxzilla_app/modules/options/data/model/response/doc_type/get_doc_type_response.dart';
import 'package:taxzilla_app/shared/data/resources/api_arguments.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

part 'doc_type_api_service.g.dart';

@RestApi()
abstract class DocTypeApiService {
  factory DocTypeApiService(Dio dio,
      {String baseUrl, ParseErrorLogger? errorLogger}) = _DocTypeApiService;

  @GET(ApiRoutes.docTypes)
  Future<HttpResponse<GetDocTypeResponse>> getDocTypes({
    @Query(ApiArguments.isActive) bool? isActive,
    @Query(ApiArguments.sortBy) String? sortBy,
    @Query(ApiArguments.sortOrder) String? sortOrder,
    @Query(ApiArguments.name) String? name,
  });

  @GET(ApiRoutes.docTypeWithId)
  Future<HttpResponse<DocTypeResponse>> getDocTypeDetailsById(
    @Path() String id,
  );

  @DELETE(ApiRoutes.deactivateDocType)
  Future<HttpResponse<DocTypeResponse>> deactivateDocType(
    @Path() String id,
  );

  @PUT(ApiRoutes.activateDocType)
  Future<HttpResponse<DocTypeResponse>> activateDocType(
    @Path() String id,
  );

  @PUT(ApiRoutes.docTypeWithId)
  Future<HttpResponse<DocTypeResponse>> updateDocType(
    @Path() String id,
    @Body() UpsertDocTypeRequest request,
  );

  @POST(ApiRoutes.docTypes)
  Future<HttpResponse<DocTypeResponse>> createDocType(
    @Body() UpsertDocTypeRequest request,
  );
}
