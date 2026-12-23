import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/modules/services/data/model/request/required_docs/delete_required_doc_request.dart';
import 'package:taxzilla_app/modules/services/data/model/request/required_docs/upsert_required_doc_request.dart';
import 'package:taxzilla_app/modules/services/data/model/response/service/required_docs/get_required_docs_response.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

part 'required_docs_api_service.g.dart';

@RestApi()
abstract class RequiredDocsApiService {
  factory RequiredDocsApiService(Dio dio,
      {String baseUrl,
      ParseErrorLogger? errorLogger}) = _RequiredDocsApiService;

  @GET(ApiRoutes.requiredDocuments)
  Future<HttpResponse<GetRequiredDocsResponse>> getRequiredDocs(
    @Path() String id,
  );

  @DELETE(ApiRoutes.requiredDocuments)
  Future<HttpResponse<GetRequiredDocsResponse>> removeRequiredDoc(
    @Path() String id,
    @Body() DeleteRequiredDocRequest request,
  );

  @PATCH(ApiRoutes.requiredDocuments)
  Future<HttpResponse<GetRequiredDocsResponse>> updateRequiredDoc(
    @Path() String id,
    @Body() UpsertRequiredDocRequest request,
  );

  @POST(ApiRoutes.requiredDocuments)
  Future<HttpResponse<GetRequiredDocsResponse>> addRequiredDoc(
    @Path() String id,
    @Body() UpsertRequiredDocRequest request,
  );
}
