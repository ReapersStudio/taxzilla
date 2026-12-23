import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/modules/document/data/model/request/create_folder_request.dart';
import 'package:taxzilla_app/modules/document/data/model/request/reject_document_request.dart';
import 'package:taxzilla_app/modules/document/data/model/request/update_document_request.dart';
import 'package:taxzilla_app/modules/document/data/model/response/document_response.dart';
import 'package:taxzilla_app/modules/document/data/model/response/get_document_download_link.dart';
import 'package:taxzilla_app/modules/document/data/model/response/get_documents_response.dart';
import 'package:taxzilla_app/shared/data/resources/api_arguments.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

part 'document_api_service.g.dart';

@RestApi()
abstract class DocumentApiService {
  factory DocumentApiService(Dio dio,
      {String? baseUrl, ParseErrorLogger? errorLogger}) = _DocumentApiService;

  @POST(ApiRoutes.createFolder)
  Future<HttpResponse<DocumentResponse>> createFolder(
    @Body() CreateFolderRequest folderRequest,
  );

  @GET(ApiRoutes.documents)
  Future<HttpResponse<GetDocumentsResponse>> getDocuments(
    @Query(ApiArguments.account) String? accountId, {
    @Query(ApiArguments.parent) String? parentId,
    @Query(ApiArguments.id) String? id,
    @Query(ApiArguments.name) String? name,
  });

  @GET(ApiRoutes.documentWithId)
  Future<HttpResponse<DocumentResponse>> getDocumentById(
    @Path() String id,
  );

  @GET(ApiRoutes.downloadDocument)
  Future<HttpResponse<GetDocumentDownloadLink>> downloadDocument(
    @Path() String id,
  );

  @PATCH(ApiRoutes.documentWithId)
  Future<HttpResponse<DocumentResponse>> updateDocument(
    @Path() String id,
    @Body() UpdateDocumentRequest updateRequest,
  );

  @POST(ApiRoutes.approveDocument)
  Future<HttpResponse<DocumentResponse>> approveDocument(
    @Path() String id,
  );

  @POST(ApiRoutes.rejectDocument)
  Future<HttpResponse<DocumentResponse>> rejectDocument(
    @Path() String id,
    @Body() RejectDocumentRequest request,
  );
}
