import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/domain/entities/district.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/districts/districts_usecase.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';

class DistrictsDropdownController extends GetxController {
  final DistrictsUsecase _districtsUsecase;
  final EventService _eventService;

  RxList<District> districts = <District>[].obs;
  RxBool isFetchingDistricts = false.obs;
  RxBool isPermissionDenied = false.obs;

  DistrictsDropdownController(this._districtsUsecase, this._eventService);

  @override
  void onInit() {
    super.onInit();

    _eventService.listenEventWithData(AppEvents.getDistrictsState, (data) {
      if (data is! String?) return;

      String? state = data;
      getDistricts(state: state);
    });

    getDistricts();
  }

  Future<void> getDistricts({String? state}) async {
    if (isFetchingDistricts.value) return;
    isFetchingDistricts(true);

    final response = await _districtsUsecase.getDistricts(
      states: state == null ? null : [state],
      sortOrder: 'asc',
      sortBy: SortBy.nameBy.id,
      isActive: true,
    );

    isPermissionDenied.value = response.status.isPermissionDenied;

    isFetchingDistricts.value = false;
    districts.value = response.data ?? [];
  }

  District? getDistrictsFromId(String? id) {
    return districts.firstWhereOrNull((e) => e.id == id);
  }
}
