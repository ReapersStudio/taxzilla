import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_workers/utils/debouncer.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart' hide FilterType;
import 'package:taxzilla_app/modules/client/domain/entities/account.dart';
import 'package:taxzilla_app/modules/client/domain/entities/accounts.dart';
import 'package:taxzilla_app/modules/client/domain/resource/enum/account_type.dart';
import 'package:taxzilla_app/modules/client/domain/resource/enum/core_business.dart';
import 'package:taxzilla_app/modules/client/domain/resource/enum/entity_type.dart';
import 'package:taxzilla_app/modules/client/domain/usecases/account/accounts_usecase.dart';
import 'package:taxzilla_app/modules/client/presentation/pages/clients/widget/create_client_page.dart';
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';
import 'package:taxzilla_app/modules/options/domain/entities/industry.dart';
import 'package:taxzilla_app/modules/options/domain/entities/sub_industry.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/modules/organizations/domain/resources/enum/filter_type.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_const.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_routes.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/enum/rows_per_page.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/extension_for_table.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class AccountsController extends GetxController {
  final AccountsUsecase _accountUsecase;
  final DashboardController _dashboardController;
  final EventService _eventService;

  RxList<Account> accounts = <Account>[].obs;
  RxBool isFetchingAccounts = false.obs;
  RxBool isCreatingAccount = false.obs;
  RxBool isPermissionDenied = false.obs;

  RxInt limit = 10.obs;
  RxInt page = 1.obs;
  RxInt total = 10.obs;
  RxInt totalPage = 1.obs;

  RxInt searchPage = 1.obs;
  RxInt searchTotal = 10.obs;
  RxInt searchTotalPage = 1.obs;

  RxList<Account> searchedAccounts = <Account>[].obs;
  Rx<TextFieldState> searchState = TextFieldState().obs;
  RxBool isSearch = false.obs;
  RxBool showCancelSearch = true.obs;
  RxBool isSearchExpanded = false.obs;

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

  Rx<TextFieldState> nameState = TextFieldState().obs;
  Rx<TextFieldState> primaryEmailState = TextFieldState().obs;
  Rx<TextFieldState> clientState = TextFieldState().obs;
  Rx<TextFieldState> accountTypeState = TextFieldState().obs;
  Rx<TextFieldState> entityTypeState = TextFieldState().obs;
  Rx<TextFieldState> aadharNoState = TextFieldState().obs;
  Rx<TextFieldState> cinNoState = TextFieldState().obs;
  Rx<TextFieldState> panNoState = TextFieldState().obs;
  Rx<TextFieldState> industryState = TextFieldState().obs;
  Rx<TextFieldState> subIndustryState = TextFieldState().obs;
  Rx<TextFieldState> croState = TextFieldState().obs;
  Rx<TextFieldState> coreBusinessState = TextFieldState().obs;
  Rx<TextFieldState> employeeCountState = TextFieldState().obs;
  Rx<TextFieldState> turnOverState = TextFieldState().obs;
  Rx<TextFieldState> incorporationDateState = TextFieldState().obs;
  Rx<TextFieldState> countryCodeState = TextFieldState().obs;
  Rx<TextFieldState> mobileNumberState = TextFieldState().obs;

  RxBool isPrimary = true.obs;
  RxBool isWhatsApp = false.obs;
  Rx<DateTime>? incorporationDate;

  Rx<FilterUserData>? selectedClient;
  Rx<Industry>? selectedIndustry;
  Rx<SubIndustry>? selectedSubIndustry;
  Rx<AccountType>? selectedAccountType;
  Rx<EntityType>? selectedEntityType;
  Rx<FilterUserData>? selectedCro;

  RxList<CoreBusiness> coreBusinesses = <CoreBusiness>[].obs;

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  Rx<TextFieldState> agentFilterState = TextFieldState().obs;
  RxList<FilterUserData> selectedAgentsData = <FilterUserData>[].obs;
  Rx<TextFieldState> croFilterState = TextFieldState().obs;
  RxList<FilterUserData> croFilteredData = <FilterUserData>[].obs;
  Rx<TextFieldState> clientFilterState = TextFieldState().obs;
  RxList<FilterUserData> selectedClientsData = <FilterUserData>[].obs;
  Rx<TextFieldState> industriesFilterState = TextFieldState().obs;
  RxList<Industry> selectedIndustriesData = <Industry>[].obs;
  Rx<TextFieldState> subIndustriesFilterState = TextFieldState().obs;
  RxList<SubIndustry> selectedSubIndustriesData = <SubIndustry>[].obs;
  RxBool isClientsExpanded = false.obs;

  PopoverController popoverController = PopoverController();
  Rx<FilterType?> selectedStatusType = FilterType.active.obs;
  Rx<TextFieldState> sortByTypeState = TextFieldState().obs;
  Rx<SortBy> selectedSortByType = SortBy.nameBy.obs;
  Rx<AccountType>? selectedAccountTypeFilter;
  Rx<EntityType>? selectedEntityTypeFilter;
  RxBool isAscending = true.obs;

  bool? get statusType => selectedStatusType.value == FilterType.any
      ? null
      : selectedStatusType.value == FilterType.active
          ? true
          : false;

  String? get sortOrderType => isAscending.value ? 'asc' : 'desc';

  List<Account> get accountsData =>
      isSearch.value ? searchedAccounts : accounts;

  RxBool isFromDocuments = false.obs;

  final Map<String, double> columnWidths = {
    'sno': 64,
    'profile': double.nan,
    'email': double.nan,
    'number': double.nan,
    'industry': double.nan,
    'sub_industry': double.nan,
  };
  RxBool isUpdatingColumnWidth = false.obs;

  final Debouncer _debouncer = Debouncer(delay: 200.milliseconds);

  AccountsController(
    this._accountUsecase,
    this._dashboardController,
    this._eventService,
  );

  @override
  void onInit() {
    super.onInit();
    Uri currentRoute = Uri.parse(_dashboardController.currentRoute.toString());

    isFromDocuments.value = currentRoute.path.contains('documents');

    countryCodeState.value.controller.text = '91';

    _eventService.listenEvent(
        AppEvents.documents, () => clearPaginationDetails());

    getAccounts();
  }

  void clearPaginationDetails() {
    limit.value = 10;
    page.value = 1;
    total.value = 10;
    totalPage.value = 1;

    searchPage.value = 1;
    searchTotal.value = 10;
    searchTotalPage.value = 1;

    searchedAccounts.value = [];
    searchState.clear();
    isSearch.value = false;
    showCancelSearch.value = true;
    isSearchExpanded.value = false;
    getAccounts();
  }

  bool get _isBasicDetailsValid =>
      _isNameValid &&
      _isEmailValid &&
      _isAccountTypeValid &&
      _isCountryCodeValid &&
      _isPhoneNumberValid;

  bool get _isNameValid {
    if (nameState.text.isEmpty) {
      nameState.error(TrConstants.nameCannotBeEmpty.tr);
      return false;
    }
    nameState.clearError();

    return true;
  }

  bool get _isAccountTypeValid {
    if (selectedAccountType == null) {
      accountTypeState.error(TrConstants.accountTypeCannotBeEmpty.tr);
      return false;
    }
    accountTypeState.clearError();

    return true;
  }

  bool get _isEmailValid {
    if (primaryEmailState.text.isNotEmpty) {
      if (!primaryEmailState.text.isEmail) {
        primaryEmailState.error(TrConstants.notValidEmail.tr);
        return false;
      }
    }

    primaryEmailState.clearError();
    return true;
  }

  bool get _isPhoneNumberValid {
    if (mobileNumberState.text.isEmpty) {
      mobileNumberState.error(TrConstants.phoneNumberCannotBeEmpty.tr);
      return false;
    }

    if (mobileNumberState.text.length < AppConstants.minPhoneNumberLength) {
      mobileNumberState.error(TrConstants.phoneNumberMustBe.tr);
      return false;
    }

    mobileNumberState.clearError();
    return true;
  }

  void onCountryCodeChange(String? code) {
    isFetchingAccounts.value = true;
    countryCodeState.value.controller.text = code ?? '';
    isFetchingAccounts.value = false;
  }

  bool get _isCountryCodeValid {
    if (countryCodeState.text.isEmpty) {
      countryCodeState.error(TrConstants.countryCannotBeEmpty.tr);
      return false;
    }

    countryCodeState.clearError();
    return true;
  }

  void onChangeIsPrimary(bool? value) {
    isPrimary.value = value ?? false;
  }

  void onChangeIsWhatsApp(bool? value) {
    isWhatsApp.value = value ?? false;
  }

  void onSelectAccountType(String? value) {
    if (value == null) return;

    AccountType? type = value.toAccountType();

    if (type == null) return;

    if (selectedAccountType == null) {
      selectedAccountType = type.obs;
      return;
    }

    selectedAccountType!.value = type;
  }

  void onAddClient() {
    if (Get.context?.isMobile ?? false) {
      Get.toNamed(AppRoutes.createClientBasics,
              id: _dashboardController.id, arguments: clientState.text)
          ?.whenComplete(() => whenCompleteAddClient());
      return;
    }

    Get.dialog(const CreateClientWithBasicDetailsDialog(),
            arguments: clientState.text)
        .whenComplete(() => whenCompleteAddClient());
  }

  void whenCompleteAddClient() {
    _eventService.addEventWithData(AppEvents.getClients, {
      'name': clientState.text,
    });
  }

  void onSelectClient(FilterUserData? client) {
    if (client == null) return;

    if (client.cro != null) onSelectCro(client.cro?.toFilterUserData());

    isFetchingAccounts.value = true;

    clientState.value.controller.text = client.user?.name.fullName ?? '';
    mobileNumberState.value.controller.text =
        client.user?.contactNumber?.number.toString() ?? '';
    primaryEmailState.value.controller.text = client.user?.email ?? '';
    onChangeIsWhatsApp(client.user?.contactNumber?.isWhatsApp);

    if (selectedClient != null) {
      selectedClient!.value = client;
      isFetchingAccounts.value = false;
      return;
    }

    selectedClient = client.obs;
    isFetchingAccounts.value = false;
  }

  void onClearClient() {
    selectedClient = null;
    clientState.clear();
    _eventService.addEventWithData(AppEvents.getClients, {});
  }

  void onSelectIndustry(Industry? industry) {
    if (industry == null) return;

    isFetchingAccounts.value = true;
    industryState.value.controller.text = industry.name ?? '';
    _eventService.addEventWithData(
        AppEvents.getSubIndustriesOfIndustry, industry.id);

    if (selectedIndustry == null) {
      selectedIndustry = industry.obs;
      isFetchingAccounts.value = false;
      return;
    }

    selectedIndustry!.value = industry;
    isFetchingAccounts.value = false;
  }

  void onSelectSubIndustry(SubIndustry? subIndustry) {
    if (subIndustry == null) return;

    isFetchingAccounts.value = true;
    subIndustryState.value.controller.text = subIndustry.name ?? '';

    if (selectedSubIndustry == null) {
      selectedSubIndustry = subIndustry.obs;
      isFetchingAccounts.value = false;
      return;
    }

    selectedSubIndustry!.value = subIndustry;
    isFetchingAccounts.value = false;
  }

  void getAccounts() async {
    if (isFetchingAccounts.value) return;

    isFetchingAccounts.value = true;

    final DataResponse<Accounts> response = await _accountUsecase.getAccounts(
      accountType: selectedAccountTypeFilter?.value.id,
      isActive: statusType,
      entityType: selectedEntityTypeFilter?.value.id,
      agents: selectedAgentsData.map((e) => e.id).toList(),
      cro: croFilteredData.map((e) => e.id).toList(),
      clients: selectedClientsData.map((e) => e.id).toList(),
      industry: selectedIndustriesData.map((e) => e.id).toList(),
      subIndustry: selectedSubIndustriesData.map((e) => e.id).toList(),
      sortBy: selectedSortByType.value.id,
      sortOrder: sortOrderType,
      limit: limit.value,
      name: searchState.text.isEmpty ? null : searchState.text,
      page: isSearch.value ? searchPage.value : page.value,
    );

    if (response.status.isNotSuccess) {
      isFetchingAccounts.value = false;
      isPermissionDenied.value = response.status.isPermissionDenied;
      if (isPermissionDenied.value) return;

      return Get.context?.showError('Get Accounts', message: response.message);
    }

    isFetchingAccounts.value = false;
    if (isSearch.value) {
      return setSearchedAccounts(response.data);
    }

    setAccounts(response.data);
  }

  void setAccounts(Accounts? data) {
    if (data == null) return;

    accounts.value = data.accounts ?? [];
    page.value = data.page ?? 1;
    total.value = data.total ?? 0;
    totalPage.value = getPages(data.total);
  }

  void setSearchedAccounts(Accounts? data) {
    if (data == null) return;

    searchedAccounts.value = data.accounts ?? [];
    searchPage.value = data.accounts.isNotNullOrEmpty() ? data.page ?? 1 : 1;
    searchTotal.value = data.total ?? 0;
    searchTotalPage.value =
        data.accounts.isNotNullOrEmpty() ? getPages(data.total) : 1;
  }

  void searchAccounts() {
    if (searchState.text.isEmpty) return;

    isSearch.value = true;
    return getAccounts();
  }

  void clearSearch() {
    isSearch.value = false;
    isSearchExpanded.value = false;
    searchState.clear();
    searchedAccounts.value = [];
    searchPage.value = 1;
    searchTotalPage.value = 1;
  }

  void onSearchChanged(String value) {
    _debouncer.call(() {
      showCancelSearch.value = value.isEmpty;

      if (value.isNotEmpty) searchAccounts();
    });
  }

  void onExpand() {
    isSearchExpanded.toggle();

    if (!isSearchExpanded.value) {
      clearSearch();
    }
  }

  void createAccount() async {
    if (isCreatingAccount.value || !_isFormValid) return;

    isCreatingAccount.value = true;

    final DataResponse<Account> response = await _accountUsecase.createAccount(
      aadharNo: int.tryParse(aadharNoState.text),
      accountType: selectedAccountType!.value.id,
      countryCode: int.tryParse(countryCodeState.text),
      number: int.tryParse(mobileNumberState.text),
      isPrimary: isPrimary.value,
      isWhatsApp: isWhatsApp.value,
      cinNo: cinNoState.text.isEmpty ? null : cinNoState.text,
      clientId: selectedClient!.value.id,
      employeeCount: int.tryParse(employeeCountState.text),
      entityType: selectedEntityType?.value.id,
      incorporationDate: incorporationDate?.value,
      industry: selectedIndustry?.value.id,
      name: nameState.text,
      panNo: panNoState.text.isEmpty ? null : panNoState.text,
      primaryEmail:
          primaryEmailState.text.isEmpty ? null : primaryEmailState.text,
      subIndustry: selectedSubIndustry?.value.id,
      turnOver: int.tryParse(turnOverState.text),
      cro: selectedCro?.value.id,
      coreBusiness: coreBusinesses,
    );

    if (response.status.isNotSuccess) {
      isCreatingAccount.value = false;
      return Get.context
          ?.showError('Create Account', message: response.message);
    }

    isCreatingAccount.value = false;
    clear();
    getAccounts();
  }

  bool get _isFormValid {
    if (!_isBasicDetailsValid) return false;

    if (selectedClient == null) {
      clientState.error('Client cannot be empty');
      return false;
    }
    clientState.clearError();

    return true;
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

  void openAccount(int index, bool isFromDocuments) {
    Get.toNamed(
      '${AppRoutes.accounts}/${accountsData[index].id}',
      id: _dashboardController.id,
      arguments: {'defaultTab': isFromDocuments ? 1 : 0},
    );
  }

  void onSelectCro(FilterUserData? employee) {
    if (employee == null) return;

    isFetchingAccounts.value = true;

    croState.value.controller.text = employee.name;

    if (selectedCro == null) {
      selectedCro = employee.obs;
      isFetchingAccounts.value = false;
      return;
    }

    selectedCro!.value = employee;
    isFetchingAccounts.value = false;
  }

  void onSelectCoreBusiness(String? id) {
    CoreBusiness? core = id.toCoreBusiness();
    if (core == null) return;

    if (coreBusinesses.any((e) => e.id == id)) {
      coreBusinesses.removeWhere((e) => e.id == id);
    } else {
      coreBusinesses.add(core);
    }

    coreBusinessState.clear();
  }

  void clear() {
    countryCodeState.value.controller.text = '91';

    isFetchingAccounts.value = false;
    isCreatingAccount.value = false;
    isPrimary.value = false;
    isWhatsApp.value = false;

    aadharNoState.clear();
    accountTypeState.clear();
    cinNoState.clear();
    clientState.clear();
    employeeCountState.clear();
    entityTypeState.clear();
    incorporationDateState.clear();
    industryState.clear();
    nameState.clear();
    mobileNumberState.clear();
    panNoState.clear();
    primaryEmailState.clear();
    subIndustryState.clear();
    turnOverState.clear();
    incorporationDate = DateTime.now().obs;
    selectedClient = null;
    selectedCro = null;
    coreBusinesses.value = [];
  }

  void onSortTypeChange(String? id) {
    if (id == null) return;
    if (sortByList.any((e) => e.id == id)) {
      SortBy? sortType = sortByList.firstWhereOrNull((e) => e.id == id);

      if (sortType == null) return;
      sortByTypeState.value.controller.text = sortType.name;
      selectedSortByType.value = sortType;
    }
  }

  void onSortOrderChange() {
    isAscending(!isAscending.value);
  }

  void onChangeAgents(FilterUserData? agent) {
    if (agent == null) return;

    if (selectedAgentsData.any((e) => e.id == agent.id)) {
      selectedAgentsData.removeWhere((e) => e.id == agent.id);
    } else {
      selectedAgentsData.add(agent);
    }

    agentFilterState.clear();
  }

  void onChangeCRO(FilterUserData? cro) {
    if (cro == null) return;

    if (croFilteredData.any((e) => e.id == cro.id)) {
      croFilteredData.removeWhere((e) => e.id == cro.id);
    } else {
      croFilteredData.add(cro);
    }

    croFilterState.clear();
  }

  void onChangeClients(FilterUserData? client) {
    if (client == null) return;

    if (selectedClientsData.any((e) => e.id == client.id)) {
      selectedClientsData.removeWhere((e) => e.id == client.id);
    } else {
      selectedClientsData.add(client);
    }

    clientFilterState.clear();
  }

  void onChangeIndustries(Industry? industry) {
    if (industry == null) return;

    if (selectedIndustriesData.any((e) => e.id == industry.id)) {
      selectedIndustriesData.removeWhere((e) => e.id == industry.id);
    } else {
      selectedIndustriesData.add(industry);
    }

    industriesFilterState.clear();
  }

  void onChangeSubIndustries(SubIndustry? subIndustry) {
    if (subIndustry == null) return;

    if (selectedSubIndustriesData.any((e) => e.id == subIndustry.id)) {
      selectedSubIndustriesData.removeWhere((e) => e.id == subIndustry.id);
    } else {
      selectedSubIndustriesData.add(subIndustry);
    }

    subIndustriesFilterState.clear();
  }

  void onAccountTypeChange(String? value) {
    if (value == null) return;

    AccountType? type = value.toAccountType();

    if (type == null) return;

    if (selectedAccountTypeFilter == null) {
      selectedAccountTypeFilter = type.obs;
      return;
    }

    selectedAccountTypeFilter!.value = type;
  }

  void onEntityTypeChange(String? value) {
    if (value == null) return;

    EntityType? type = value.toEntityType();

    if (type == null) return;

    if (selectedEntityTypeFilter == null) {
      selectedEntityTypeFilter = type.obs;
      return;
    }

    selectedEntityTypeFilter!.value = type;
  }

  void expandClients() {
    isClientsExpanded(!isClientsExpanded.value);
  }

  void onFilter() {
    page.value = 1;
    searchPage.value = 1;

    onPopOverClose();
    getAccounts();
  }

  void onFilterClear() {
    if (selectedClientsData.isNotEmpty ||
        selectedAgentsData.isNotEmpty ||
        croFilteredData.isNotEmpty ||
        selectedIndustriesData.isNotEmpty ||
        selectedSubIndustriesData.isNotEmpty ||
        selectedAccountTypeFilter != null ||
        selectedEntityTypeFilter != null ||
        selectedStatusType.value != FilterType.active ||
        selectedSortByType.value != SortBy.nameBy ||
        !isAscending.value) {
      selectedAgentsData.value = [];
      croFilteredData.value = [];
      selectedClientsData.value = [];
      selectedIndustriesData.value = [];
      selectedSubIndustriesData.value = [];
      selectedAccountTypeFilter = null;
      selectedEntityTypeFilter = null;
      selectedStatusType.value = FilterType.active;
      selectedSortByType.value = SortBy.nameBy;
      isAscending.value = true;
      entityTypeState.clear();
      accountTypeState.clear();
      return onFilter();
    }
    onPopOverClose();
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
      getAccounts();
      return;
    }

    page.value = value;
    getAccounts();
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
    getAccounts();
  }

  bool onColumnResizeUpdate(ColumnResizeUpdateDetails details) {
    if (details.width < AppSizes.tableColumnMinWidth) return false;

    isUpdatingColumnWidth.value = true;
    columnWidths[details.column.columnName] = details.width;

    isUpdatingColumnWidth.value = false;

    return true;
  }
}
