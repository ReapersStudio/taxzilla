import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/domain/entities/user_data.dart';
import 'package:taxzilla_app/shared/domain/entities/users_data.dart';

abstract class AgentUsecase {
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

  Future<DataResponse> createAgent({
    required String firstName,
    String? middleName,
    String? lastName,
    String? email,
    required int countryCode,
    required int number,
    bool? isPrimary,
    bool? isWhatsApp,
  });

  Future<DataResponse> createAgentForUser(String id);

  Future<DataResponse> updateAgent({
    required String id,
    required String firstName,
    String? middleName,
    String? lastName,
    String? email,
    required int countryCode,
    required int number,
    bool? isPrimary,
    bool? isWhatsApp,
  });
}
