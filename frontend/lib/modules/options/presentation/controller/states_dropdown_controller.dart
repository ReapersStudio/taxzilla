import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/domain/entities/state.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/state/states_usecase.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';

class StatesDropdownController extends GetxController {
  final StatesUsecase _statesUsecase;
  final EventService _eventService;

  RxList<State> states = <State>[].obs;
  RxBool isFetchingStates = false.obs;
  RxBool isPermissionDenied = false.obs;

  StatesDropdownController(this._statesUsecase, this._eventService);

  @override
  void onInit() {
    super.onInit();

    _eventService.listenEventWithData(AppEvents.getStatesOfCountry, (data) {
      if (data is! String?) return;

      String? country = data;
      getStates(country: country);
    });

    getStates();
  }

  Future<void> getStates({String? country}) async {
    isFetchingStates.value = true;

    final response = await _statesUsecase.getStates(
      countries: country == null ? null : [country],
      sortOrder: 'asc',
      sortBy: SortBy.nameBy.id,
      isActive: true,
    );

    isPermissionDenied.value = response.status.isPermissionDenied;

    isFetchingStates.value = false;
    states.value = response.data ?? [];
  }

  State? getStateFromId(String? id) {
    return states.firstWhereOrNull((state) => state.id == id);
  }
}
