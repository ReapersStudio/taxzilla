import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart' hide FilterType;
import 'package:taxzilla_app/modules/organizations/domain/resources/enum/filter_type.dart';
import 'package:taxzilla_app/modules/passwords/domain/entities/password_site.dart';
import 'package:taxzilla_app/modules/passwords/domain/entities/password_sites_data.dart';
import 'package:taxzilla_app/modules/passwords/domain/usecase/password_site/password_site_usecase.dart';
import 'package:taxzilla_app/modules/passwords/presentation/pages/password_sites/widget/activate_deactivate_password_site_dialog.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class PasswordSitesController extends GetxController {
  final PasswordSiteUsecase _passwordSiteUsecase;
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  late PopoverController popoverController;

  RxList<PasswordSite> passwordSites = <PasswordSite>[].obs;
  RxBool isFetchingPasswordSites = false.obs;
  RxBool isPermissionDenied = false.obs;

  Rx<TextFieldState> titleState = TextFieldState().obs;
  Rx<TextFieldState> urlState = TextFieldState().obs;
  Rx<TextFieldState> expiresInDaysState = TextFieldState().obs;

  RxBool isCreatingPasswordSite = false.obs;

  Rx<PasswordSite>? selectedPasswordSite;
  RxBool isEdit = false.obs;

  RxBool isActivatingOrDeactivating = false.obs;

  Rx<FilterType?> selectedStatusType = FilterType.active.obs;
  Rx<TextFieldState> sortByTypeState = TextFieldState().obs;
  Rx<SortBy> selectedSortByType = SortBy.nameBy.obs;

  RxBool isAscending = true.obs;
  String? get sortOrderType => isAscending.value ? 'asc' : 'desc';

  bool? get statusType => selectedStatusType.value == FilterType.any
      ? null
      : selectedStatusType.value == FilterType.active
          ? true
          : false;

  final Map<String, double> columnWidths = {
    'sno': 68,
    'type': double.nan,
    'edit': double.nan,
    'active': double.nan,
  };
  RxBool isUpdatingColumnWidth = false.obs;

  PasswordSitesController(
    this._passwordSiteUsecase,
  );

  @override
  void onInit() {
    super.onInit();
    popoverController = PopoverController();

    getPasswordSites();
  }

  Future<void> getPasswordSites() async {
    if (isFetchingPasswordSites.value) return;

    isFetchingPasswordSites.value = true;

    final DataResponse<PasswordSitesData> response =
        await _passwordSiteUsecase.getPasswordSites(
      isActive: statusType,
      sortBy: selectedSortByType.value.id,
      sortOrder: sortOrderType,
    );

    if (response.status.isNotSuccess) {
      isFetchingPasswordSites.value = false;
      isPermissionDenied.value = response.status.isPermissionDenied;
      if (isPermissionDenied.value) return;

      return Get.context?.showError(response.message ?? 'Try again');
    }

    isFetchingPasswordSites.value = false;
    passwordSites.value = response.data?.items ?? [];
  }

  bool get isCreatingPasswordSiteValid {
    if (isCreatingPasswordSite.value) return false;

    if (titleState.text.isEmpty) {
      titleState.error(TrConstants.titleCannotBeEmpty.tr);
      return false;
    }
    titleState.clearError();

    if (urlState.text.isEmpty) {
      urlState.error(TrConstants.urlCannotBeEmpty.tr);
      return false;
    }

    if (!urlState.text.isURL) {
      urlState.error(TrConstants.checkYourUrl.tr);
      return false;
    }
    urlState.clearError();

    return true;
  }

  void createOrUpdatePasswordSite() {
    return isEdit.value ? updatePasswordSite() : createPasswordSite();
  }

  void createPasswordSite() async {
    if (!isCreatingPasswordSiteValid) return;

    isCreatingPasswordSite(true);

    final DataResponse<PasswordSite> response =
        await _passwordSiteUsecase.createPasswordSite(
      title: titleState.text,
      url: urlState.text,
      expiresInDays: int.tryParse(expiresInDaysState.text),
    );

    handleResponse(response);
  }

  void updatePasswordSite() async {
    if (selectedPasswordSite == null || !isCreatingPasswordSiteValid) return;

    isCreatingPasswordSite(true);

    final DataResponse<PasswordSite> response =
        await _passwordSiteUsecase.updatePasswordSite(
      id: selectedPasswordSite!.value.id,
      title: titleState.text,
      url: urlState.text,
      expiresInDays: int.tryParse(expiresInDaysState.text),
    );

    handleResponse(response);
  }

  void handleResponse(DataResponse<PasswordSite> response) {
    if (response.status.isNotSuccess) {
      isCreatingPasswordSite(false);
      isActivatingOrDeactivating(false);
      return Get.context?.showError(response.message ?? '');
    }

    Get.context?.showSuccess(response.message ?? '');
    closeDrawer();
    clear();
    closeDialog();
    getPasswordSites();
  }

  void closeDialog() {
    if (Get.isDialogOpen == true) {
      Get.back();
    }
  }

  void selectPasswordSite(String id) {
    PasswordSite? passwordSite =
        passwordSites.firstWhereOrNull((e) => e.id == id);

    if (passwordSite == null) return;

    openDrawer();
    setPasswordSite(passwordSite);
  }

  void onActivateDeactivate(String id) async {
    PasswordSite? passwordSite =
        passwordSites.firstWhereOrNull((e) => e.id == id);

    if (passwordSite == null) {
      isActivatingOrDeactivating.value = false;
      return;
    }
    Get.dialog(
      ActivateDeactivatePasswordSiteDialog(
        name: passwordSite.title ?? '',
        isActive: passwordSite.isActive == true,
        onConfirm: () => activateOrDeactivate(passwordSite),
      ),
    );
  }

  void activateOrDeactivate(PasswordSite passwordSite) async {
    if (isActivatingOrDeactivating.value) return;

    isActivatingOrDeactivating.value = true;
    final DataResponse<PasswordSite> response = passwordSite.isActive == true
        ? await _passwordSiteUsecase.deactivatePasswordSite(passwordSite.id)
        : await _passwordSiteUsecase.activatePasswordSite(passwordSite.id);

    handleResponse(response);
  }

  bool onColumnResizeUpdate(ColumnResizeUpdateDetails details) {
    if (details.width < AppSizes.tableColumnMinWidth) return false;

    isUpdatingColumnWidth.value = true;
    columnWidths[details.column.columnName] = details.width;
    isUpdatingColumnWidth.value = false;
    return true;
  }

  void setPasswordSite(PasswordSite passwordSite) {
    isEdit(true);
    titleState.value.controller.text = passwordSite.title ?? '';
    urlState.value.controller.text = passwordSite.url ?? '';
    expiresInDaysState.value.controller.text =
        passwordSite.expiresInDays?.toString() ?? '';

    if (selectedPasswordSite != null) {
      selectedPasswordSite!(passwordSite);
      return;
    }
    selectedPasswordSite = passwordSite.obs;
  }

  void clear() {
    titleState.clear();
    urlState.clear();
    expiresInDaysState.clear();
    isCreatingPasswordSite(false);
    isEdit(false);
    isActivatingOrDeactivating(false);
    selectedPasswordSite = null;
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

  void onFilter() {
    onPopOverClose();
    getPasswordSites();
  }

  void onFilterClear() {
    if (selectedStatusType.value != FilterType.active ||
        selectedSortByType.value != SortBy.nameBy ||
        !isAscending.value) {
      selectedStatusType.value = FilterType.active;
      selectedSortByType.value = SortBy.nameBy;
      isAscending.value = true;

      return onFilter();
    }
    onPopOverClose();
  }

  void onChangedFilter(FilterType? value) {
    selectedStatusType.value = value;
  }

  void openDrawer() {
    if (scaffoldKey.currentState?.isEndDrawerOpen != true) {
      scaffoldKey.currentState?.openEndDrawer();
    }
  }

  void closeDrawer() {
    if (scaffoldKey.currentState?.isEndDrawerOpen == true) {
      scaffoldKey.currentState?.closeEndDrawer();
    }
  }

  void onPopOverClose() {
    popoverController.close();
  }
}
