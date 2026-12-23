import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_workers/utils/debouncer.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/enum/user_type.dart';
import 'package:taxzilla_app/modules/external/domain/usecases/agent/agent_usecase.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/domain/entities/user_data.dart';
import 'package:taxzilla_app/shared/domain/entities/users_data.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';

class AgentsDropdownController extends GetxController {
  final AgentUsecase _agentUsecase;
  final EventService _eventService;

  RxList<FilterUserData> agents = <FilterUserData>[].obs;
  RxBool isFetchingAgents = false.obs;
  RxInt totalAgents = 0.obs;

  int page = 1;

  final Debouncer _debouncer = Debouncer(delay: 200.milliseconds);

  AgentsDropdownController(this._agentUsecase, this._eventService);

  @override
  void onInit() {
    super.onInit();
    _eventService.listenEventWithData(AppEvents.refreshAgentDropdown, (name) {
      getAgents(name: name);
    });

    getAgents();
  }

  Future<void> getAgents({
    String? name,
    int limit = 30,
    bool isFromDropdown = false,
  }) async {
    if (isFetchingAgents.value) return;

    if (!isFromDropdown && !isFetchingAgents.value) {
      isFetchingAgents.value = true;
    }

    final DataResponse<UsersData> response = await _agentUsecase.getAgents(
      sortOrder: 'asc',
      sortBy: SortBy.nameBy.id,
      isActive: true,
      limit: limit,
      name: name.isNullOrEmpty ? null : name,
      page: page,
    );

    if (response.data?.items != null) {
      final data = response.data!.items!.toFilterUserData(UserType.agent);
      agents.value = data;
      totalAgents.value = response.data?.total ?? 0;
    }

    isFetchingAgents.value = false;
  }

  void onChangeAgentDropdown(String? value) {
    _debouncer.call(() => getAgents(name: value));
  }

  void addToAgents(List<FilterUserData>? list) {
    if (list.isNullOrEmpty()) return;

    for (var agent in list!) {
      if (agents.any((e) => e.id == agent.id)) continue;
      agents.add(agent);
    }
    isFetchingAgents.value = false;
  }

  Future<void> getAgent({String? id}) async {
    if (id == null) return;

    final DataResponse<UserData> response =
        await _agentUsecase.getAgentDetailsById(id);

    if (response.data != null) {
      addToAgents([response.data!].toFilterUserData(UserType.agent));
    }
  }

  Future<FilterUserData?> getAgentFromId(String? id) async {
    if (id == null) return null;

    int maxRetries = 1;
    int attempt = 0;

    FilterUserData? agent;

    while (attempt <= maxRetries) {
      agent = agents.firstWhereOrNull((e) => e.id == id);
      if (agent != null) return agent;

      if (attempt == maxRetries) break;
      await getAgent(id: id);

      attempt++;
    }

    return agent;
  }

  Future<FilterUserData?> getAgentFromName(String? name) async {
    if (name == null) return null;

    int maxRetries = 1;
    int attempt = 0;

    FilterUserData? agent;

    while (attempt <= maxRetries) {
      agent = agents
          .firstWhereOrNull((e) => e.name.toLowerCase() == name.toLowerCase());
      if (agent != null) return agent;

      if (attempt == maxRetries) break;

      if (agents.length < totalAgents.value) {
        await getAgents(isFromDropdown: true, limit: totalAgents.value);
      }
      attempt++;
    }

    return agent;
  }
}
