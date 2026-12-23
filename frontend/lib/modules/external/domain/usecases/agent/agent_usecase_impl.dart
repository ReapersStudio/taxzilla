import 'package:extension_kit/extension_kit.dart';
import 'package:taxzilla_app/shared/data/models/request/convert_to_user_request.dart';
import 'package:taxzilla_app/modules/external/data/model/request/upsert_agent_request.dart';
import 'package:taxzilla_app/modules/external/domain/repositories/agent_repository.dart';
import 'package:taxzilla_app/modules/external/domain/usecases/agent/agent_usecase.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/contact_number.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/domain/entities/user_data.dart';
import 'package:taxzilla_app/shared/domain/entities/users_data.dart';

class AgentUsecaseImpl implements AgentUsecase {
  final AgentsRepository _agentsRepository;

  AgentUsecaseImpl(this._agentsRepository);

  @override
  Future<DataResponse> activateAgent(String id) async {
    return await _agentsRepository.activateAgent(id);
  }

  @override
  Future<DataResponse> createAgent({
    required String firstName,
    String? middleName,
    String? lastName,
    String? email,
    required int countryCode,
    required int number,
    bool? isPrimary,
    bool? isWhatsApp,
  }) async {
    UpsertAgentRequest request = UpsertAgentRequest(
      name: Name(
        first: firstName,
        middle: middleName.isNullOrEmpty ? null : middleName,
        last: lastName.isNullOrEmpty ? null : lastName,
      ),
      email: email.isNullOrEmpty ? null : email,
      contactNumber: ContactNumber(
        countryCode: countryCode,
        number: number,
        isPrimary: isPrimary,
        isWhatsApp: isWhatsApp,
      ),
    );

    return await _agentsRepository.createAgent(request);
  }

  @override
  Future<DataResponse> createAgentForUser(String id) async {
    ConvertToUserRequest request = ConvertToUserRequest(userId: id);
    return await _agentsRepository.createAgentForUser(request);
  }

  @override
  Future<DataResponse> deactivateAgent(String id) async {
    return await _agentsRepository.deactivateAgent(id);
  }

  @override
  Future<DataResponse<UserData>> getAgentDetailsById(String id) async {
    return await _agentsRepository.getAgentDetailsById(id);
  }

  @override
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
  }) async {
    return await _agentsRepository.getAgents(
      countries: countries,
      createdBy: createdBy,
      districts: districts,
      isActive: isActive,
      referredBy: referredBy,
      sortBy: sortBy,
      sortOrder: sortOrder,
      states: states,
      name: name,
      limit: limit,
      page: page,
    );
  }

  @override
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
  }) async {
    UpsertAgentRequest request = UpsertAgentRequest(
      name: Name(
        first: firstName,
        middle: middleName.isNullOrEmpty ? null : middleName,
        last: lastName.isNullOrEmpty ? null : lastName,
      ),
      email: email.isNullOrEmpty ? null : email,
      contactNumber: ContactNumber(
        countryCode: countryCode,
        number: number,
        isPrimary: isPrimary,
        isWhatsApp: isWhatsApp,
      ),
    );
    return await _agentsRepository.updateAgent(id: id, request: request);
  }
}
