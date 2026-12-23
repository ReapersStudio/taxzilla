import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart' hide FilterType;
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';
import 'package:taxzilla_app/modules/organizations/domain/resources/enum/filter_type.dart';
import 'package:taxzilla_app/modules/services/domain/entities/service.dart';
import 'package:taxzilla_app/modules/services/domain/entities/vertical.dart';
import 'package:taxzilla_app/modules/services/domain/resources/approval_status.dart';
import 'package:taxzilla_app/modules/services/domain/usecases/service/service_usecase.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/paginated_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_routes.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/enum/rows_per_page.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/extension_for_table.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class ServicesController extends GetxController {
  final ServiceUsecase _serviceUsecase;
  final DashboardController _dashboardController;
  final EventService _eventService;

  RxBool isPermissionDenied = false.obs;
  RxList<Service> services = <Service>[].obs;
  RxBool isFetchingServices = false.obs;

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
  late PopoverController popoverController;
  Rx<FilterType?> selectedStatusType = FilterType.active.obs;
  Rx<ApprovalStatus?> selectedApprovalStatusType = ApprovalStatus.any.obs;
  Rx<TextFieldState> approvalStatusState = TextFieldState().obs;
  RxList<Vertical> verticalsFilteredData = <Vertical>[].obs;
  Rx<TextFieldState> verticalsFilterState = TextFieldState().obs;

  Rx<TextFieldState> sortByTypeState = TextFieldState().obs;
  Rx<SortBy> selectedSortByType = SortBy.nameBy.obs;
  RxBool isAscending = true.obs;

  bool? get statusType => selectedStatusType.value == FilterType.any
      ? null
      : selectedStatusType.value == FilterType.active
          ? true
          : false;

  bool? get approvalStatusType =>
      selectedApprovalStatusType.value == ApprovalStatus.approved
          ? true
          : selectedApprovalStatusType.value == ApprovalStatus.notApproved
              ? false
              : null;

  String? get sortOrderType => isAscending.value ? 'asc' : 'desc';

  RxList<Service> searchedServices = <Service>[].obs;
  Rx<TextFieldState> searchState = TextFieldState().obs;
  RxBool isSearch = false.obs;
  RxBool showCancelSearch = true.obs;
  RxBool isSearchExpanded = false.obs;

  List<Service> get servicesData =>
      isSearch.value ? searchedServices : services;

  final Map<String, double> columnWidths = {
    'sno': 64,
    'vertical': double.nan,
    'name': double.nan,
  };
  RxBool isUpdatingColumnWidth = false.obs;

  ServicesController(
    this._dashboardController,
    this._serviceUsecase,
    this._eventService,
  );

  @override
  void onInit() {
    super.onInit();

    _eventService.listenEvent(AppEvents.refreshServices, () {
      getServices();
    });

    getServices();
    popoverController = PopoverController();
  }

  void getServices() async {
    if (isFetchingServices.value) return;

    isFetchingServices.value = true;

    final DataResponse<PaginatedResponse<Service>> response =
        await _serviceUsecase.getServices(
      isActive: statusType,
      isApproved: approvalStatusType,
      sortBy: selectedSortByType.value.id,
      sortOrder: sortOrderType,
      verticals: verticalsFilteredData.map((e) => e.id).toList(),
      name: searchState.text.isEmpty ? null : searchState.text,
      limit: limit.value,
      page: isSearch.value ? searchPage.value : page.value,
    );

    if (response.status.isNotSuccess) {
      isFetchingServices.value = false;
      isPermissionDenied.value = response.status.isPermissionDenied;
      if (isPermissionDenied.value) return;

      return Get.context
          ?.showError(TrConstants.services.tr, message: response.message);
    }

    isFetchingServices.value = false;
    if (isSearch.value) {
      return setSearchedServices(response.data);
    }

    setServices(response.data);
  }

  void setServices(PaginatedResponse<Service>? data) {
    if (data == null) return;

    services.value = data.items ?? [];
    page.value = data.items.isNotNullOrEmpty() ? data.page ?? 1 : 1;
    total.value = data.total ?? 0;
    totalPage.value = data.items.isNotNullOrEmpty() ? getPages(data.total) : 1;
  }

  void setSearchedServices(PaginatedResponse<Service>? data) {
    if (data == null) return;

    searchedServices.value = data.items ?? [];
    searchTotal.value = data.total ?? 0;
    searchPage.value = data.items.isNotNullOrEmpty() ? data.page ?? 1 : 1;
    searchTotalPage.value =
        data.items.isNotNullOrEmpty() ? getPages(data.total) : 1;
  }

  void searchServices() {
    if (searchState.text.isEmpty) return;

    isSearch.value = true;
    return getServices();
  }

  void clearSearch() {
    isSearch.value = false;
    isSearchExpanded.value = false;
    searchState.clear();
    searchedServices.value = [];
    searchPage.value = 1;
    searchTotalPage.value = 1;
  }

  void onSearchChanged(String value) {
    showCancelSearch.value = value.isEmpty;

    if (value.isNotEmpty) searchServices();
  }

  void onExpand() {
    isSearchExpanded.toggle();

    if (!isSearchExpanded.value) {
      clearSearch();
    }
  }

  void onCreate() {
    Get.toNamed(AppRoutes.newService, id: _dashboardController.id);
  }

  void clear() {
    isFetchingServices(false);
    isActivatingOrDeactivating(false);
  }

  void onChangeVertical(Vertical? vertical) {
    if (vertical == null) return;

    if (verticalsFilteredData.any((e) => e.id == vertical.id)) {
      verticalsFilteredData.removeWhere((e) => e.id == vertical.id);
    } else {
      verticalsFilteredData.add(vertical);
    }

    verticalsFilterState.clear();
  }

  void onFilter() {
    page.value = 1;
    searchPage.value = 1;

    onPopOverClose();
    getServices();
  }

  void onSortTypeChange(String? id) {
    if (id == null) return;
    if (sortByList.any((e) => e.id == id)) {
      SortBy? sortType = sortByList.firstWhereOrNull(
        (e) => e.id == id,
      );

      if (sortType == null) return;
      sortByTypeState.value.controller.text = sortType.name;
      selectedSortByType.value = sortType;
    }
  }

  void onSortOrderChange() {
    isAscending(!isAscending.value);
  }

  void onChangedFilter(FilterType? value) {
    selectedStatusType.value = value;
  }

  void onChangedApprovalStatusFilter(String? value) {
    selectedApprovalStatusType.value = value.toApprovalStatus();
  }

  void onPopOverClose() {
    popoverController.close();
  }

  void onFilterClear() {
    if (verticalsFilteredData.isNotEmpty ||
        selectedStatusType.value != FilterType.active ||
        selectedApprovalStatusType.value != ApprovalStatus.any) {
      verticalsFilteredData.clear();
      selectedStatusType.value = FilterType.active;
      selectedApprovalStatusType.value = ApprovalStatus.any;
      searchState.clear();
      isSearch.value = false;
      searchedServices.value = [];

      return onFilter();
    }
    onPopOverClose();
  }

  void openService(int index) {
    String id = servicesData[index].id;

    Get.toNamed(
      '${AppRoutes.services}/$id',
      id: _dashboardController.id,
    );
  }

  int getPages(int? length) {
    return length == null ? 1 : (length / limit.value).ceilToDouble().toInt();
  }

  void changePage(int value) {
    if (isSearch.value) {
      searchPage.value = value;
      getServices();
      return;
    }

    page.value = value;
    getServices();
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
    getServices();
  }

  bool onColumnResizeUpdate(ColumnResizeUpdateDetails details) {
    if (details.width < AppSizes.tableColumnMinWidth) return false;

    isUpdatingColumnWidth.value = true;
    columnWidths[details.column.columnName] = details.width;

    isUpdatingColumnWidth.value = false;

    return true;
  }
}
