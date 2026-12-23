import 'package:taxzilla_app/shared/data/models/request/convert_to_user_request.dart';
import 'package:taxzilla_app/modules/external/data/model/request/upsert_agent_request.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/domain/entities/user_data.dart';
import 'package:taxzilla_app/shared/domain/entities/users_data.dart';

abstract class AgentsRepository {
  Future<DataResponse<UsersData>> getAgents({
    List<String>? countries,
    List<String>? states,
    List<String>? districts,
    List<String>? createdBy,
    List<String>? referredBy,
    bool? isActive,
    String? sortOrder,
    String? sortBy,
    String? name,
    int? limit,
    int? page,
  });

  Future<DataResponse<UserData>> getAgentDetailsById(String id);

  Future<DataResponse> deactivateAgent(String id);

  Future<DataResponse> activateAgent(String id);

  Future<DataResponse> createAgent(UpsertAgentRequest request);

  Future<DataResponse> createAgentForUser(ConvertToUserRequest request);

  Future<DataResponse> updateAgent(
      {required String id, required UpsertAgentRequest request});

  Future<DataResponse<UserData>> transferAgent({required String id});
}
