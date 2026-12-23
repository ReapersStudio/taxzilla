import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/modules/organizations/data/model/request/create_vendor_request.dart';
import 'package:taxzilla_app/modules/organizations/data/model/request/update_vendor_request.dart';
import 'package:taxzilla_app/modules/organizations/data/model/response/vendors/upsert_vendors_response.dart';
import 'package:taxzilla_app/modules/organizations/data/model/response/vendors/vendor_response.dart';
import 'package:taxzilla_app/shared/data/models/request/convert_to_user_request.dart';
import 'package:taxzilla_app/shared/data/models/response/get_user_data_response.dart';
import 'package:taxzilla_app/shared/data/resources/api_arguments.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

part 'vendor_api_service.g.dart';

@RestApi()
abstract class VendorApiService {
  factory VendorApiService(Dio dio,
      {String baseUrl, ParseErrorLogger? errorLogger}) = _VendorApiService;

  @GET(ApiRoutes.vendors)
  Future<HttpResponse<GetUserDataResponse>> getVendors({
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

  @GET(ApiRoutes.vendorWithId)
  Future<HttpResponse<VendorResponse>> getVendorById(
    @Path() String id,
  );

  @DELETE(ApiRoutes.deactivateVendor)
  Future<HttpResponse<UpsertVendorResponse>> deactivateVendor(
    @Path() String id,
  );

  @PUT(ApiRoutes.activateVendor)
  Future<HttpResponse<UpsertVendorResponse>> activateVendor(
    @Path() String id,
  );

  @PUT(ApiRoutes.vendorWithId)
  Future<HttpResponse<VendorResponse>> updateVendor(
    @Path() String id,
    @Body() UpdateVendorRequest vendorUpdateDetails,
  );

  @POST(ApiRoutes.vendors)
  Future<HttpResponse<VendorResponse>> createVendor(
    @Body() CreateVendorRequest vendorDetails,
  );

  @POST(ApiRoutes.vendorsForUser)
  Future<HttpResponse<UpsertVendorResponse>> createVendorForUser(
    @Body() ConvertToUserRequest request,
  );
}
