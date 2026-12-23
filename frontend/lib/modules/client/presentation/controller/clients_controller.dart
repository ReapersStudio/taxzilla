import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart' hide State;
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart' hide FilterType;
import 'package:taxzilla_app/modules/client/domain/usecases/clients_usecase.dart';
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/filter_values.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/domain/entities/user.dart';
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

class ClientsController extends GetxController {
  final ClientsUsecase _clientUsecase;
  final DashboardController _dashboardController;
  final EventService _eventService;

  RxList<UserData> clients = <UserData>[].obs;
  RxBool isFetchingClients = false.obs;
  RxBool isPermissionDenied = false.obs;
  RxBool isConflict = false.obs;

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

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  PopoverController popoverController = PopoverController();

  RxList<FilterUserData> employees = <FilterUserData>[].obs;

  RxList<UserData> searchedClients = <UserData>[].obs;
  Rx<TextFieldState> searchState = TextFieldState().obs;
  RxBool isSearch = false.obs;
  RxBool showCancelSearch = true.obs;
  RxBool isSearchExpanded = false.obs;

  Rx<FilterValues> filterValues = FilterValues(
    sortOrder: 'asc',
    isActive: true,
    sortBy: SortBy.nameBy.id,
  ).obs;

  List<UserData> get clientsData => isSearch.value ? searchedClients : clients;

  Rx<User>? selectedUserForCreateClient;

  final Map<String, double> columnWidths = {
    'sno': 64,
    'profile': double.nan,
    'email': double.nan,
    'number': double.nan,
  };
  RxBool isUpdatingColumnWidth = false.obs;

  ClientsController(
    this._clientUsecase,
    this._dashboardController,
    this._eventService,
  );

  @override
  void onInit() {
    super.onInit();

    _eventService.listenEvent(AppEvents.clientCreated, () {
      closeEndDrawer();
      getClients();
    });

    getClients();
  }

  void getClients() async {
    if (isFetchingClients.value) return;

    isFetchingClients.value = true;

    final DataResponse<UsersData> response = await _clientUsecase.getClients(
      countries: filterValues.value.countries,
      states: filterValues.value.states,
      districts: filterValues.value.districts,
      sortBy: filterValues.value.sortBy,
      sortOrder: filterValues.value.sortOrder,
      createdBy: filterValues.value.createdBy,
      referredBy: filterValues.value.referredBy,
      cro: filterValues.value.cro,
      isActive: filterValues.value.isActive,
      name:
          !isSearch.value || searchState.text.isEmpty ? null : searchState.text,
      limit: limit.value,
      page: isSearch.value ? searchPage.value : page.value,
    );

    if (response.status.isNotSuccess) {
      isFetchingClients.value = false;
      isPermissionDenied.value = response.status.isPermissionDenied;
      if (isPermissionDenied.value) return;

      return Get.context?.showError('Client', message: response.message);
    }

    isFetchingClients.value = false;
    if (isSearch.value) {
      return setSearchedClients(response.data);
    }

    setClients(response.data);
  }

  void setClients(UsersData? data) {
    if (data == null) return;

    clients.value = data.items ?? [];
    page.value = data.items.isNotNullOrEmpty() ? data.page ?? 1 : 1;
    total.value = data.total ?? 0;
    totalPage.value = data.items.isNotNullOrEmpty() ? getPages(data.total) : 1;
  }

  void setSearchedClients(UsersData? data) {
    if (data == null) return;

    searchedClients.value = data.items ?? [];
    searchPage.value = data.items.isNotNullOrEmpty() ? data.page ?? 1 : 1;
    searchTotal.value = data.total ?? 0;
    searchTotalPage.value =
        data.items.isNotNullOrEmpty() ? getPages(data.total) : 1;
  }

  void searchClients() {
    if (searchState.text.isEmpty) return;

    isSearch.value = true;
    return getClients();
  }

  void clearSearch() {
    isSearch.value = false;
    isSearchExpanded.value = false;
    searchState.clear();
    searchedClients.value = [];
    searchPage.value = 1;
    searchTotalPage.value = 1;
  }

  void onSearchChanged(String value) {
    showCancelSearch.value = value.isEmpty;

    if (value.isNotEmpty) searchClients();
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
      return Get.context?.showError(title ?? TrConstants.createClient.tr,
          message: response.message ?? '');
    }

    Get.context?.showSuccess(response.message ?? '');
    closeEndDrawer();
    getClients();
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
    searchedClients.value = [];

    filterValues.value = FilterValues(
      isActive: true,
      sortOrder: 'asc',
      sortBy: SortBy.nameBy.id,
    );
    return onFilter();
  }

  void filterClients(FilterValues data) {
    filterValues.value = data;
    return onFilter();
  }

  void onFilter() {
    page.value = 1;
    searchPage.value = 1;

    onPopOverClose();
    getClients();
  }

  void onPopOverClose() {
    popoverController.close();
  }

  void openClient(int index) {
    Get.toNamed(
      '${AppRoutes.clients}/${clientsData[index].id}',
      id: _dashboardController.id,
    );
  }

  void selectUserForCreateClient(User user) {
    if (selectedUserForCreateClient == null) {
      selectedUserForCreateClient = user.obs;
      return;
    }

    selectedUserForCreateClient!.value = user;
  }

  int getPages(int? length) {
    return length == null ? 1 : (length / limit.value).ceilToDouble().toInt();
  }

  void changePage(int value) {
    if (isSearch.value) {
      searchPage.value = value;
      getClients();
      return;
    }

    page.value = value;
    getClients();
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
    getClients();
  }

  bool onColumnResizeUpdate(ColumnResizeUpdateDetails details) {
    if (details.width < AppSizes.tableColumnMinWidth) return false;

    isUpdatingColumnWidth.value = true;
    columnWidths[details.column.columnName] = details.width;

    isUpdatingColumnWidth.value = false;

    return true;
  }

  void clear(bool isOpened) {
    if (!isOpened) _eventService.addEvent(AppEvents.clearCreateClient);
  }
}
