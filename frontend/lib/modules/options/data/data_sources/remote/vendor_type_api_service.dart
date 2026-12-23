import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/modules/options/data/model/request/upsert_vendor_type_request.dart';
import 'package:taxzilla_app/modules/options/data/model/response/vendor_type/get_vendor_type_response.dart';
import 'package:taxzilla_app/modules/options/data/model/response/vendor_type/vendor_type_response.dart';
import 'package:taxzilla_app/shared/data/resources/api_arguments.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

part 'vendor_type_api_service.g.dart';

@RestApi()
abstract class VendorTypeApiService {
  factory VendorTypeApiService(Dio dio,
      {String baseUrl, ParseErrorLogger? errorLogger}) = _VendorTypeApiService;

  @GET(ApiRoutes.vendorTypes)
  Future<HttpResponse<GetVendorTypeResponse>> getVendorTypes({
    @Query(ApiArguments.isActive) bool? isActive,
    @Query(ApiArguments.sortBy) String? sortBy,
    @Query(ApiArguments.sortOrder) String? sortOrder,
    @Query(ApiArguments.createdBy) String? createdBy,
    @Query(ApiArguments.name) String? name,
    @Query(ApiArguments.page) int? page,
    @Query(ApiArguments.limit) int? limit,
  });

  @GET(ApiRoutes.vendorTypeWithId)
  Future<HttpResponse<VendorTypeResponse>> getVendorTypeDetailsById(
    @Path() String id,
  );

  @DELETE(ApiRoutes.deactivateVendorType)
  Future<HttpResponse<VendorTypeResponse>> deactivateVendorType(
    @Path() String id,
  );

  @PUT(ApiRoutes.activateVendorType)
  Future<HttpResponse<VendorTypeResponse>> activateVendorType(
    @Path() String id,
  );

  @PUT(ApiRoutes.vendorTypeWithId)
  Future<HttpResponse<VendorTypeResponse>> updateVendorType(
    @Path() String id,
    @Body() UpsertVendorTypeRequest vendorTypeUpdateDetails,
  );

  @POST(ApiRoutes.vendorTypes)
  Future<HttpResponse<VendorTypeResponse>> createVendorType(
    @Body() UpsertVendorTypeRequest vendorTypeUpdateDetails,
  );
}
