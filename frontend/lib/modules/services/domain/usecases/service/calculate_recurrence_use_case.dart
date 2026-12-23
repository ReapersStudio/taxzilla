import 'package:taxzilla_app/modules/services/data/model/request/service/next_recurrence_request.dart';
import 'package:taxzilla_app/modules/services/domain/entities/recurrence_info.dart';
import 'package:taxzilla_app/modules/services/domain/repositories/service_repository.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class CalculateRecurrenceUseCase {
  final ServiceRepository _serviceRepository;

  final String serviceId;
  final DateTime startDate;

  CalculateRecurrenceUseCase(
    this._serviceRepository, {
    required this.serviceId,
    required this.startDate,
  });

  Future<DataResponse<RecurrenceInfo>> call() async {
    return await _serviceRepository.calculateRecurrence(
        id: serviceId, request: NextRecurrenceRequest(startDate: startDate));
  }
}
