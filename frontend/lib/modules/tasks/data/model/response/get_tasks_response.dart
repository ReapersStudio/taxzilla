/*
 * Copyright (c) 2025.
 */

import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/task.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/paginated_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'get_tasks_response.g.dart';

@JsonSerializable()
class GetTasksResponse extends DataResponse<PaginatedResponse<Task>> {
  GetTasksResponse({
    super.data,
    super.message,
  });

  factory GetTasksResponse.fromJson(Map<String, dynamic> json) =>
      _$GetTasksResponseFromJson(json);
}
