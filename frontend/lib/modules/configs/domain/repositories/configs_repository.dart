import 'package:taxzilla_app/modules/configs/data/models/request/task_status_request.dart';
import 'package:taxzilla_app/modules/configs/data/models/request/update_roles_request.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/modules/configs/data/models/request/update_prefixes_request.dart';
import 'package:taxzilla_app/modules/configs/data/models/request/update_quote_request.dart';
import 'package:taxzilla_app/modules/configs/domain/entities/configs.dart';

abstract class ConfigsRepository {
  Future<DataResponse<Configs>> getConfigs();

  Future<DataResponse<Configs>> updatePrefixes(UpdatePrefixesRequest request);

  Future<DataResponse<Configs>> updateRoles(UpdateRolesRequest request);

  Future<DataResponse<Configs>> updateQuote(UpdateQuoteRequest request);

  Future<DataResponse<Configs>> createTaskStatus(
      CreateTaskStatusRequest request);

  Future<DataResponse<Configs>> updateTaskStatus(
      UpdateTaskStatusRequest request);

  Future<DataResponse<Configs>> deleteTaskStatus(String id);

  Future<DataResponse<Configs>> activateTaskStatus(String id);
}
