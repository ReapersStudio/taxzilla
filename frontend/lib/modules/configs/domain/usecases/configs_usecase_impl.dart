
import 'package:taxzilla_app/modules/configs/data/models/request/task_status_request.dart';
import 'package:taxzilla_app/modules/configs/data/models/request/update_roles_request.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/modules/configs/data/models/request/update_prefixes_request.dart';
import 'package:taxzilla_app/modules/configs/data/models/request/update_quote_request.dart';
import 'package:taxzilla_app/modules/configs/domain/entities/configs.dart';
import 'package:taxzilla_app/modules/configs/domain/repositories/configs_repository.dart';
import 'package:taxzilla_app/modules/configs/domain/usecases/configs_usecase.dart';

class ConfigsUsecaseImpl implements ConfigsUsecase {
  final ConfigsRepository _configsRepository;

  ConfigsUsecaseImpl(this._configsRepository);

  @override
  Future<DataResponse<Configs>> getConfigs() async {
    return await _configsRepository.getConfigs();
  }

  @override
  Future<DataResponse<Configs>> updatePrefixes(
      {String? enquiriesPrefix,
      String? jobsPrefix,
      String? tasksPrefix}) async {
    UpdatePrefixesRequest request = UpdatePrefixesRequest(
        enquiriesPrefix: enquiriesPrefix,
        jobsPrefix: jobsPrefix,
        tasksPrefix: tasksPrefix);

    return await _configsRepository.updatePrefixes(request);
  }

  @override
  Future<DataResponse<Configs>> updateRoles({
    String? cro,
    String? admin,
  }) async {
    UpdateRolesRequest request = UpdateRolesRequest(
      cro: cro,
      admin: admin,
    );

    return await _configsRepository.updateRoles(request);
  }

  @override
  Future<DataResponse<Configs>> updateQuote(String quote) async {
    UpdateQuoteRequest request = UpdateQuoteRequest(quoteOfTheDay: quote);

    return await _configsRepository.updateQuote(request);
  }

  @override
  Future<DataResponse<Configs>> activateTaskStatus({required String id}) async {
    return await _configsRepository.activateTaskStatus(id);
  }

  @override
  Future<DataResponse<Configs>> createTaskStatus(
      {required String name, required String color}) async {
    CreateTaskStatusRequest request =
        CreateTaskStatusRequest(color: color, name: name);
    return await _configsRepository.createTaskStatus(request);
  }

  @override
  Future<DataResponse<Configs>> deleteTaskStatus({required String id}) async {
    return await _configsRepository.deleteTaskStatus(id);
  }

  @override
  Future<DataResponse<Configs>> updateTaskStatus(
      {required String id, required String color}) async {
    UpdateTaskStatusRequest request =
        UpdateTaskStatusRequest(color: color, id: id);

    return await _configsRepository.updateTaskStatus(request);
  }
}
