import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/modules/configs/domain/entities/configs.dart';

abstract class ConfigsUsecase {
  Future<DataResponse<Configs>> getConfigs();

  Future<DataResponse<Configs>> updatePrefixes({
    String? enquiriesPrefix,
    String? jobsPrefix,
    String? tasksPrefix,
  });

  Future<DataResponse<Configs>> updateRoles({
    String? cro,
    String? admin,
  });

  Future<DataResponse<Configs>> updateQuote(String quote);

  Future<DataResponse<Configs>> createTaskStatus(
      {required String name, required String color});

  Future<DataResponse<Configs>> updateTaskStatus(
      {required String id, required String color});

  Future<DataResponse<Configs>> deleteTaskStatus({required String id});

  Future<DataResponse<Configs>> activateTaskStatus({required String id});
}
