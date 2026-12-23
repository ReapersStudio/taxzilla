import 'package:taxzilla_app/modules/services/domain/entities/vertical.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class VerticalUsecase {
  Future<DataResponse<List<Vertical>>> getVerticals({
    bool? isActive,
    String? sortOrder,
    String? sortBy,
  });

  Future<DataResponse<Vertical>> getVerticalDetailsById(String id);

  Future<DataResponse<Vertical>> deactivateVertical(String id);

  Future<DataResponse<Vertical>> activateVertical(String id);

  Future<DataResponse<Vertical>> createVertical({required String name});

  Future<DataResponse<Vertical>> updateVertical(
      {required String id, required String name});
}
