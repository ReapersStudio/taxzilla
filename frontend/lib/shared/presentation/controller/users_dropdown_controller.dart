import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_workers/utils/debouncer.dart';
import 'package:taxzilla_app/modules/home/domain/usecases/users_usecase.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/domain/entities/user.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';

class UsersDropdownController extends GetxController {
  final UsersUsecase _usersUsecase;
  final EventService _eventService;

  RxList<FilterUserData> users = <FilterUserData>[].obs;
  RxBool isFetchingUsers = false.obs;

  RxBool isPermissionDenied = false.obs;

  final Debouncer _debouncer = Debouncer(delay: 200.milliseconds);

  UsersDropdownController(this._usersUsecase, this._eventService);

  @override
  void onInit() {
    super.onInit();

    _eventService.listenEventWithData(AppEvents.getUsers, handleEvent);

    getUsers();
  }

  void handleEvent(dynamic map) async {
    bool isString = map is String?;

    if (!isString) return await getUsers();

    String? name = map;

    users.value = [];
    getUsers(name: name);
  }

  Future<void> getUsers({String? name, bool isFromDropdown = false}) async {
    if (!isFromDropdown && !isFetchingUsers.value) {
      isFetchingUsers.value = true;
    }

    final DataResponse<List<User>> response = await _usersUsecase.getAllUsers(
      limit: 20,
      search: name.isNullOrEmpty ? null : name,
    );

    users.value = response.data.toFilterUserData();
    isFetchingUsers.value = false;
  }

  void onChangeUserDropdown(String? value) {
    _debouncer.call(() => getUsers(name: value));
  }

  void addToUsers(List<FilterUserData>? list) {
    if (list.isNullOrEmpty()) return;

    for (var user in list!) {
      if (users.any((e) => e.id == user.id)) continue;
      users.add(user);
    }
    isFetchingUsers.value = false;
  }

  Future<void> getUser({String? id}) async {
    if (id == null) return;

    final DataResponse<User> response =
        await _usersUsecase.getUserDetailsById(id: id);

    if (response.data != null) {
      addToUsers([response.data!].toFilterUserData());
    }
  }

  Future<FilterUserData?> getUserFromId(String? id) async {
    if (id == null) return null;

    int maxRetries = 1;
    int attempt = 0;

    FilterUserData? user;

    while (attempt <= maxRetries) {
      user = users.firstWhereOrNull((e) => e.id == id);
      if (user != null) return user;

      if (attempt == maxRetries) break;
      await getUser(id: id);

      attempt++;
    }

    return user;
  }

  Future<FilterUserData?> getUserFromName(String? name) async {
    if (name == null) return null;

    int maxRetries = 1;
    int attempt = 0;

    FilterUserData? user;

    while (attempt <= maxRetries) {
      user = users
          .firstWhereOrNull((e) => e.name.toLowerCase() == name.toLowerCase());
      if (user != null) return user;

      if (attempt == maxRetries) break;
      await getUsers(name: name, isFromDropdown: true);

      attempt++;
    }

    return user;
  }
}
