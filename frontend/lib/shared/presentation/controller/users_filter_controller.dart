import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/domain/entities/country.dart';
import 'package:taxzilla_app/modules/options/domain/entities/district.dart';
import 'package:taxzilla_app/modules/options/domain/entities/state.dart';
import 'package:taxzilla_app/modules/organizations/domain/resources/enum/filter_type.dart';
import 'package:taxzilla_app/shared/data/models/filter_values.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_order.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';

class UsersFilterController extends GetxController {
  Rx<FilterType> selectedStatusType = FilterType.active.obs;

  RxList<Country> countriesFilteredData = <Country>[].obs;
  Rx<TextFieldState> countriesFilterState = TextFieldState().obs;
  RxList<State> statesFilteredData = <State>[].obs;
  Rx<TextFieldState> statesFilterState = TextFieldState().obs;
  RxList<District> districtsFilteredData = <District>[].obs;
  Rx<TextFieldState> districtsFilterState = TextFieldState().obs;

  Rx<TextFieldState> sortTypeState = TextFieldState().obs;
  Rx<SortBy> selectedSortType = SortBy.nameBy.obs;
  Rx<TextFieldState> sortOrderTypeState = TextFieldState().obs;
  Rx<SortOrder>? selectedSortOrderType;
  RxBool isAscending = true.obs;

  RxList<FilterUserData> createdByFilteredData = <FilterUserData>[].obs;
  Rx<TextFieldState> createdByFilteredState = TextFieldState().obs;

  RxList<FilterUserData> referredByFilteredData = <FilterUserData>[].obs;
  Rx<TextFieldState> referredByFilteredState = TextFieldState().obs;

  RxList<FilterUserData> croFilteredData = <FilterUserData>[].obs;
  Rx<TextFieldState> croFilteredState = TextFieldState().obs;

  String? get sortOrderType => isAscending.value ? 'asc' : 'desc';
  bool? get statusType => selectedStatusType.value == FilterType.any
      ? null
      : selectedStatusType.value == FilterType.active
          ? true
          : false;

  UsersFilterController();

  void onChangeCountries(Country? data) {
    if (data == null) return;

    if (countriesFilteredData.any((e) => e.id == data.id)) {
      countriesFilteredData.removeWhere((e) => e.id == data.id);
    } else {
      countriesFilteredData.add(data);
    }

    countriesFilterState.clear();
  }

  void onChangeStates(State? data) {
    if (data == null) return;

    if (statesFilteredData.any((e) => e.id == data.id)) {
      statesFilteredData.removeWhere((e) => e.id == data.id);
    } else {
      statesFilteredData.add(data);
    }

    statesFilterState.clear();
  }

  void onChangeDistricts(District? data) {
    if (data == null) return;

    if (districtsFilteredData.any((e) => e.id == data.id)) {
      districtsFilteredData.removeWhere((e) => e.id == data.id);
    } else {
      districtsFilteredData.add(data);
    }

    districtsFilterState.clear();
  }

  void onSortTypeChange(String? id) {
    if (id == null) return;
    if (sortByList.any((e) => e.id == id)) {
      SortBy? sortType = sortByList.firstWhereOrNull(
        (e) => e.id == id,
      );

      if (sortType == null) return;

      sortTypeState.value.controller.text = sortType.name;

      selectedSortType = sortType.obs;
    }
  }

  void onSortOrderTypeChange(String? id) {
    if (id == null) return;
    if (SortOrder.values.any((e) => e.id == id)) {
      SortOrder? sortOrderType = SortOrder.values.firstWhereOrNull(
        (e) => e.id == id,
      );

      if (sortOrderType == null) return;

      sortOrderTypeState.value.controller.text = sortOrderType.name;

      if (selectedSortOrderType != null) {
        selectedSortOrderType!(sortOrderType);
        return;
      }
      selectedSortOrderType = sortOrderType.obs;
    }
  }

  void onChangeCreatedBy(FilterUserData? user) {
    if (user == null) return;

    if (createdByFilteredData.any((e) => e.id == user.id)) {
      createdByFilteredData.removeWhere((e) => e.id == user.id);
    } else {
      createdByFilteredData.add(user);
    }

    createdByFilteredState.clear();
  }

  void onChangeCRO(FilterUserData? user) {
    if (user == null) return;

    if (croFilteredData.any((e) => e.id == user.id)) {
      croFilteredData.removeWhere((e) => e.id == user.id);
    } else {
      croFilteredData.add(user);
    }

    croFilteredState.clear();
  }

  void onChangeReferedBy(FilterUserData? user) {
    if (user == null) return;

    if (referredByFilteredData.any((e) => e.id == user.id)) {
      referredByFilteredData.removeWhere((e) => e.id == user.id);
    } else {
      referredByFilteredData.add(user);
    }

    referredByFilteredState.clear();
  }

  FilterValues onFilter() {
    return FilterValues(
      countries: countriesFilteredData.map((e) => e.name ?? '').toList(),
      states: statesFilteredData.map((e) => e.name ?? '').toList(),
      districts: districtsFilteredData.map((e) => e.name ?? '').toList(),
      isActive: statusType,
      sortBy: selectedSortType.value.id,
      sortOrder: sortOrderType,
      createdBy: createdByFilteredData.map((e) => e.id).toList(),
      referredBy: referredByFilteredData.map((e) => e.id).toList(),
      cro: croFilteredData.map((e) => e.id).toList(),
    );
  }

  void onSortOrderChange() {
    isAscending(!isAscending.value);
  }

  void onFilterClear() {
    if (countriesFilteredData.isNotEmpty ||
        statesFilteredData.isNotEmpty ||
        districtsFilteredData.isNotEmpty ||
        createdByFilteredData.isNotEmpty ||
        referredByFilteredData.isNotEmpty ||
        croFilteredData.isNotEmpty ||
        selectedStatusType.value != FilterType.active ||
        selectedSortType.value != SortBy.nameBy ||
        !isAscending.value) {
      countriesFilteredData.clear();
      statesFilteredData.clear();
      districtsFilteredData.clear();
      createdByFilteredData.clear();
      referredByFilteredData.clear();
      croFilteredData.clear();
      selectedStatusType.value = FilterType.active;
      selectedSortType.value = SortBy.nameBy;
      isAscending(true);
    }
  }

  void onChangeStatusType(FilterType? value) {
    selectedStatusType.value = value ?? FilterType.active;
  }
}
