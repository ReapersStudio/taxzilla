/*
 * Copyright (c) 2025.
 */

import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/task.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'task_response.g.dart';

@JsonSerializable()
class TaskResponse extends DataResponse<Task> {
  TaskResponse({
    super.data,
    super.message,
  });

  factory TaskResponse.fromJson(Map<String, dynamic> json) =>
      _$TaskResponseFromJson(json);
}
