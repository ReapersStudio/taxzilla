import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_workers/utils/debouncer.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/enum/user_type.dart';
import 'package:taxzilla_app/modules/client/domain/usecases/clients_usecase.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/domain/entities/users_data.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';

class ClientsDropdownController extends GetxController {
  final ClientsUsecase _clientUsecase;
  final EventService _eventService;

  RxList<FilterUserData> clients = <FilterUserData>[].obs;
  RxBool isFetchingClients = false.obs;

  final Debouncer _debouncer = Debouncer(delay: 200.milliseconds);

  ClientsDropdownController(this._clientUsecase, this._eventService);

  @override
  void onInit() {
    super.onInit();

    _eventService.listenEventWithData(AppEvents.getClients, handleEvent);

    _eventService.listenEventWithData(AppEvents.getClientsOfAgent, handleEvent);

    getClients();
  }

  void handleEvent(dynamic map) async {
    bool isMap = map is Map<String, dynamic>?;

    if (!isMap) return await getClients();

    Map<String, dynamic>? data = map;
    String? agent = data?['agentId'];
    String? name = data?['name'];

    clients.value = [];
    getClients(name: name, agentId: agent);
  }

  Future<void> getClients(
      {String? name, int limit = 10, String? agentId}) async {
    isFetchingClients.value = true;

    final DataResponse<UsersData> response = await _clientUsecase.getClients(
      sortOrder: 'asc',
      sortBy: SortBy.nameBy.id,
      isActive: true,
      limit: limit,
      page: 1,
      name: name.isNullOrEmpty ? null : name,
      agents: agentId == null ? null : [agentId],
    );

    if (response.status.isNotSuccess) {
      isFetchingClients.value = false;
      return;
    }

    clients.value =
        (response.data?.items ?? []).toFilterUserData(UserType.client);
    isFetchingClients.value = false;
  }

  void onChangeClientDropdown(String? value) {
    _debouncer.call(() => getClients(name: value));
  }

  FilterUserData? getClientFromId(String? id) {
    return clients.firstWhereOrNull((e) => e.id == id);
  }
}
