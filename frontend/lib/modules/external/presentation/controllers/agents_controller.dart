import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:flutter/material.dart' hide State;
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart' hide FilterType;
import 'package:taxzilla_app/modules/external/domain/usecases/agent/agent_usecase.dart';
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/filter_values.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/entities/user_data.dart';
import 'package:taxzilla_app/shared/domain/entities/users_data.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_routes.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/enum/rows_per_page.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/extension_for_table.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class AgentsController extends GetxController {
  final AgentUsecase _agentUsecase;
  final DashboardController _dashboardController;
  final EventService _eventService;

  RxList<UserData> agents = <UserData>[].obs;
  RxBool isFetchingAgents = false.obs;
  RxBool isPermissionDenied = false.obs;

  RxInt limit = 10.obs;
  RxInt page = 1.obs;
  RxInt total = 0.obs;
  RxInt totalPage = 1.obs;

  RxInt searchPage = 1.obs;
  RxInt searchTotal = 10.obs;
  RxInt searchTotalPage = 1.obs;

  String getIndexValue(int index) {
    return (index, isSearch.value ? searchPage.value : page.value, limit.value)
        .getCurrentIndex;
  }

  final Rx<TextFieldState> rowsPerPageState = TextFieldState().obs;

  String get currentPage => isSearch.value
      ? (searchPage.value, searchTotal.value, limit.value).getRange
      : (page.value, total.value, limit.value).getRange;

  bool get canGoToPreviousPage => isSearch.value ? searchPage > 1 : page > 1;
  bool get canGoToNextPage => isSearch.value
      ? searchPage < searchTotalPage.value
      : page < totalPage.value;

  RxBool isActivatingOrDeactivating = false.obs;

  PopoverController popoverController = PopoverController();

  RxList<UserData> searchedAgents = <UserData>[].obs;
  Rx<TextFieldState> searchState = TextFieldState().obs;
  RxBool isSearch = false.obs;
  RxBool showCancelSearch = true.obs;
  RxBool isSearchExpanded = false.obs;

  Rx<FilterValues> filterValues = FilterValues(
    sortOrder: 'asc',
    isActive: true,
    sortBy: SortBy.nameBy.id,
  ).obs;

  List<UserData> get agentsData => isSearch.value ? searchedAgents : agents;

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  final Map<String, double> columnWidths = {
    'sno': 64,
    'profile': double.nan,
    'email': double.nan,
    'number': double.nan,
    'edit': double.nan,
  };
  RxBool isUpdatingColumnWidth = false.obs;

  AgentsController(
    this._agentUsecase,
    this._dashboardController,
    this._eventService,
  );

  @override
  void onInit() {
    super.onInit();

    _eventService.listenEvent(AppEvents.agentUpdated, () {
      clearFilter();
    });

    _eventService.listenEvent(AppEvents.agentCreated, () {
      closeEndDrawer();
      getAgents();
    });

    getAgents();
  }

  void openAgent(int index) {
    Get.toNamed(
      '${AppRoutes.agents}/${agents[index].id}',
      id: _dashboardController.id,
    );
  }

  void getAgents() async {
    if (isFetchingAgents.value) return;

    isFetchingAgents.value = true;

    final DataResponse<UsersData> response = await _agentUsecase.getAgents(
      countries: filterValues.value.countries,
      states: filterValues.value.states,
      districts: filterValues.value.districts,
      sortBy: filterValues.value.sortBy,
      sortOrder: filterValues.value.sortOrder,
      createdBy: filterValues.value.createdBy,
      referredBy: filterValues.value.referredBy,
      isActive: filterValues.value.isActive,
      name:
          !isSearch.value || searchState.text.isEmpty ? null : searchState.text,
      limit: limit.value,
      page: isSearch.value ? searchPage.value : page.value,
    );

    if (response.status.isNotSuccess) {
      isFetchingAgents.value = false;
      isPermissionDenied.value = response.status.isPermissionDenied;
      if (isPermissionDenied.value) return;

      return Get.context?.showError('Agent', message: response.message);
    }

    isFetchingAgents.value = false;

    if (isSearch.value) {
      return setSearchedAgents(response.data);
    }
    setAgents(response.data);
  }

  void setAgents(UsersData? data) {
    if (data == null) return;

    agents.value = data.items ?? [];
    page.value = data.items.isNotNullOrEmpty() ? data.page ?? 1 : 1;
    total.value = data.total ?? 0;
    totalPage.value = data.items.isNotNullOrEmpty() ? getPages(data.total) : 1;
  }

  void setSearchedAgents(UsersData? data) {
    if (data == null) return;

    searchedAgents.value = data.items ?? [];
    searchTotal.value = data.total ?? 0;
    searchPage.value = data.items.isNotNullOrEmpty() ? data.page ?? 1 : 1;
    searchTotalPage.value =
        data.items.isNotNullOrEmpty() ? getPages(data.total) : 1;
  }

  void searchAgents() {
    if (searchState.text.isEmpty) return;

    isSearch.value = true;
    return getAgents();
  }

  void clearSearch() {
    isSearch.value = false;
    isSearchExpanded.value = false;
    searchState.clear();
    searchedAgents.value = [];
    searchPage.value = 1;
    searchTotalPage.value = 1;
  }

  void onSearchChanged(String value) {
    showCancelSearch.value = value.isEmpty;

    if (value.isNotEmpty) searchAgents();
  }

  void onExpand() {
    isSearchExpanded.toggle();

    if (!isSearchExpanded.value) {
      clearSearch();
    }
  }

  void handleResponse(DataResponse response, {String? title}) {
    if (response.status.isNotSuccess) {
      isActivatingOrDeactivating(false);
      return Get.context?.showError(title ?? TrConstants.createAgent.tr,
          message: response.message ?? '');
    }

    isActivatingOrDeactivating.value = false;
    getAgents();
    closeEndDrawer();
    Get.context?.showSuccess(response.message ?? '');
  }

  void onActivateDeactivate(String agentId) async {
    if (isActivatingOrDeactivating.value) return;

    isActivatingOrDeactivating.value = true;

    UserData? agent = agentsData.firstWhereOrNull((e) => e.id == agentId);

    if (agent == null) {
      isActivatingOrDeactivating.value = false;
      return;
    }

    final DataResponse response = agent.isActive == true
        ? await _agentUsecase.deactivateAgent(agentId)
        : await _agentUsecase.activateAgent(agentId);

    handleResponse(response,
        title: agent.isActive == true
            ? TrConstants.activateAgent.tr
            : TrConstants.deactivateAgent.tr);
  }

  void openEndDrawer() {
    if (scaffoldKey.currentState?.isEndDrawerOpen != true) {
      scaffoldKey.currentState?.openEndDrawer();
    }
  }

  void closeEndDrawer() {
    if (scaffoldKey.currentState?.isEndDrawerOpen == true) {
      scaffoldKey.currentState?.closeEndDrawer();
    }
  }

  void clearFilter() {
    searchState.clear();
    isSearch.value = false;
    searchedAgents.value = [];

    filterValues.value = FilterValues(
      isActive: true,
      sortOrder: 'asc',
      sortBy: SortBy.nameBy.id,
    );
    return onFilter();
  }

  void filterAgents(FilterValues data) {
    filterValues.value = data;
    return onFilter();
  }

  void onFilter() {
    page.value = 1;
    searchPage.value = 1;

    onPopOverClose();
    getAgents();
  }

  void onPopOverClose() {
    popoverController.close();
  }

  int getPages(int? length) {
    return length == null ? 1 : (length / limit.value).ceilToDouble().toInt();
  }

  void changePage(int value) {
    if (isSearch.value) {
      searchPage.value = value;
      getAgents();
      return;
    }

    page.value = value;
    getAgents();
  }

  void previousPage() {
    changePage(isSearch.value ? searchPage.value - 1 : page.value - 1);
  }

  void nextPage() {
    changePage(isSearch.value ? searchPage.value + 1 : page.value + 1);
  }

  void firstPage() {
    changePage(1);
  }

  void lastPage() {
    changePage(isSearch.value ? searchTotalPage.value : totalPage.value);
  }

  void changedLimit(String? value) {
    RowsPerPage? rows = value.toRowsPerPage();
    if (rows == null) return;

    limit.value = rows.value;
    page.value = 1;
    searchPage.value = 1;
    getAgents();
  }

  bool onColumnResizeUpdate(ColumnResizeUpdateDetails details) {
    if (details.width < AppSizes.tableColumnMinWidth) return false;

    isUpdatingColumnWidth.value = true;
    columnWidths[details.column.columnName] = details.width;

    isUpdatingColumnWidth.value = false;

    return true;
  }

  void clear(bool isOpened) {
    if (!isOpened) _eventService.addEvent(AppEvents.clearCreateAgent);
  }
}
