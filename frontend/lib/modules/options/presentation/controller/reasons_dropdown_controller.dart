import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/domain/entities/reason.dart';
import 'package:taxzilla_app/modules/options/domain/resources/reason_type.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/reason/reasons_usecase.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

class ReasonsDropdownController extends GetxController {
  final ReasonsUsecase _reasonsUsecase;

  RxList<Reason> reasons = <Reason>[].obs;
  RxBool isFetchingReasons = false.obs;
  RxBool isPermissionDenied = false.obs;

  ReasonsDropdownController(this._reasonsUsecase);

  Future<List<Reason>> getReasons({ReasonType? type}) async {
    isFetchingReasons.value = true;
    final response = await _reasonsUsecase.getReasons(type: type?.id);

    isPermissionDenied.value = response.status.isPermissionDenied;

    reasons.value = response.data ?? [];
    isFetchingReasons.value = false;
    return response.data ?? [];
  }

  List<Reason> getReasonsOfType(ReasonType type) =>
      reasons.where((e) => e.type.toReasonType() == type).toList();

  Reason? getReasonFromId(String? id) =>
      reasons.firstWhereOrNull((e) => e.id == id);
}
