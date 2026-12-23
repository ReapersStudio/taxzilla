import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/modules/home/data/model/request/reset_password_request.dart';
import 'package:taxzilla_app/modules/home/data/model/request/update_user_contact_info.dart';
import 'package:taxzilla_app/modules/home/data/model/request/update_user_request.dart';
import 'package:taxzilla_app/modules/home/data/model/response/create_user_response.dart';
import 'package:taxzilla_app/modules/home/data/model/response/get_users_response.dart';
import 'package:taxzilla_app/modules/home/data/model/response/user_response.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/request/create_user_request.dart';
import 'package:taxzilla_app/shared/data/resources/api_arguments.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';
import 'package:taxzilla_app/shared/domain/entities/user.dart';

part 'users_api_service.g.dart';

@RestApi()
abstract class UsersApiService {
  factory UsersApiService(Dio dio,
      {String baseUrl, ParseErrorLogger? errorLogger}) = _UsersApiService;

  @GET(ApiRoutes.users)
  Future<HttpResponse<GetUsersResponse>> getUsers({
    @Query(ApiArguments.isActive) bool? isActive,
    @Query(ApiArguments.limit) int? limit,
    @Query(ApiArguments.search) String? search,
  });

  @GET(ApiRoutes.userWithId)
  Future<HttpResponse<UserResponse>> getUserById(@Path() String id);

  @PUT(ApiRoutes.userWithId)
  Future<HttpResponse<DataResponse<User>>> updateUser(
    @Path() String id,
    @Body() UpdateUserRequest request,
  );

  @PUT(ApiRoutes.updateUserContactInfo)
  Future<HttpResponse<DataResponse<User>>> updateUserContactInfo(
    @Path() String id,
    @Body() UpdateUserContactInfo request,
  );

  @PUT(ApiRoutes.updateVerificationStatus)
  Future<HttpResponse<DataResponse<User>>> updateVerificationStatus(
    @Path() String id,
  );

  @POST(ApiRoutes.resetPassword)
  Future<HttpResponse<DataResponse<User>>> resetPassword(
    @Path() String id,
    @Body() ResetPasswordRequest request,
  );

  @POST(ApiRoutes.users)
  Future<HttpResponse<DataResponse<CreateUserResponse>>> createUser(
    @Body() CreateUserRequest request,
  );
}
