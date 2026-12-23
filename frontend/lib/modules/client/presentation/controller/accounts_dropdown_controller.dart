import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_workers/utils/debouncer.dart';
import 'package:taxzilla_app/modules/client/domain/entities/account.dart';
import 'package:taxzilla_app/modules/client/domain/entities/accounts.dart';
import 'package:taxzilla_app/modules/client/domain/usecases/account/accounts_usecase.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';

class AccountsDropdownController extends GetxController {
  final AccountsUsecase _accountsUsecase;
  final EventService _eventService;

  RxList<FilterUserData> accounts = <FilterUserData>[].obs;
  RxBool isFetchingAccounts = false.obs;
  RxInt totalAccounts = 0.obs;

  final Debouncer _debouncer = Debouncer(delay: 200.milliseconds);

  AccountsDropdownController(this._accountsUsecase, this._eventService);

  @override
  void onInit() {
    super.onInit();

    _eventService.listenEvent(AppEvents.getAccounts, () {
      getAccounts();
    });

    _eventService.listenEventWithData(
        AppEvents.getAccountsOfAgent, handleEvent);

    getAccounts();
  }

  void handleEvent(dynamic map) async {
    bool isMap = map is Map<String, dynamic>?;

    if (!isMap) return await getAccounts();

    Map<String, dynamic>? data = map;
    String? agent = data?['agentId'];
    String? name = data?['name'];

    accounts.value = [];
    getAccounts(name: name, agentId: agent);
  }

  Future<void> getAccounts({
    String? name,
    String? agentId,
    int limit = 30,
    bool isFromDropdown = false,
  }) async {
    if (isFetchingAccounts.value) return;

    if (!isFromDropdown && !isFetchingAccounts.value) {
      isFetchingAccounts.value = true;
    }

    final DataResponse<Accounts> response = await _accountsUsecase.getAccounts(
      sortOrder: 'asc',
      sortBy: SortBy.nameBy.id,
      isActive: true,
      name: name,
      agents: agentId == null ? null : [agentId],
      limit: limit,
    );

    if (response.data?.accounts != null) {
      final data = (response.data!.accounts!).toFilterUserData();
      accounts.value = data;
      totalAccounts.value = response.data?.total ?? 0;
    }

    isFetchingAccounts.value = false;
  }

  void onChangeAccountDropdown(String? value,
      {String? agent}) {
    _debouncer.call(() => getAccounts(
        name: value, agentId: agent));
  }

  void addToAccounts(List<FilterUserData>? list) {
    if (list.isNullOrEmpty()) return;

    for (var account in list!) {
      if (accounts.any((e) => e.id == account.id)) continue;
      accounts.add(account);
    }
    isFetchingAccounts.value = false;
  }

  Future<void> getAccount({String? id}) async {
    if (id == null) return;

    final DataResponse<Account> response =
        await _accountsUsecase.getAccountDetailsById(id);

    if (response.data != null) {
      addToAccounts([response.data!.toFilterUserData()]);
    }
  }

  Future<FilterUserData?> getAccountFromId(String? id) async {
    if (id == null) return null;

    int maxRetries = 1;
    int attempt = 0;

    FilterUserData? account;

    while (attempt <= maxRetries) {
      account = accounts.firstWhereOrNull((e) => e.id == id);
      if (account != null) return account;

      if (attempt == maxRetries) break;
      await getAccount(id: id);

      attempt++;
    }

    return account;
  }

  Future<FilterUserData?> getAccountFromName(String? name) async {
    if (name == null) return null;

    int maxRetries = 1;
    int attempt = 0;

    FilterUserData? account;

    while (attempt <= maxRetries) {
      account = accounts
          .firstWhereOrNull((e) => e.name.toLowerCase() == name.toLowerCase());
      if (account != null) return account;

      if (attempt == maxRetries) break;

      if (accounts.length < totalAccounts.value) {
        await getAccounts(isFromDropdown: true, limit: totalAccounts.value);
      }
      attempt++;
    }

    return account;
  }
}
