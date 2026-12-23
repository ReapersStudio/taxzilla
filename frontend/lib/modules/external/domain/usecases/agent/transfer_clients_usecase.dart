import 'package:taxzilla_app/modules/external/domain/repositories/agent_repository.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/domain/entities/user_data.dart';

class TransferClientsUsecase {
  final AgentsRepository agentRepository;

  final String id;

  TransferClientsUsecase(this.agentRepository, {required this.id});

  Future<DataResponse<UserData>> call() async {
    return await agentRepository.transferAgent(id: id);
  }
}
