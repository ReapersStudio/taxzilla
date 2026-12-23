import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_workers/utils/debouncer.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/enum/user_type.dart';
import 'package:taxzilla_app/modules/organizations/domain/usecases/vendors/vendors_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/domain/entities/users_data.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';

class VendorsDropdownController extends GetxController {
  final VendorsUsecase _vendorsUsecase;

  RxList<FilterUserData> vendors = <FilterUserData>[].obs;
  RxBool isFetchingVendors = false.obs;

  final Debouncer _debouncer = Debouncer(delay: 200.milliseconds);

  VendorsDropdownController(this._vendorsUsecase);

  @override
  void onInit() {
    super.onInit();
    getVendors();
  }

  Future<List<FilterUserData>> getVendors(
      {String? name, int limit = 30}) async {
    isFetchingVendors.value = true;

    final DataResponse<UsersData> response = await _vendorsUsecase.getVendors(
      sortOrder: 'asc',
      sortBy: SortBy.nameBy.id,
      isActive: true,
      limit: limit,
      page: 1,
      name: name.isNullOrEmpty ? null : name,
    );

    if (response.status.isNotSuccess) {
      isFetchingVendors.value = false;
      return [];
    }

    vendors.value =
        (response.data?.items ?? []).toFilterUserData(UserType.vendor);
    isFetchingVendors.value = false;

    return (response.data?.items ?? []).toFilterUserData(UserType.vendor);
  }

  void onChangeVendorDropdown(String? value) {
    _debouncer.call(() => getVendors(name: value));
  }

  FilterUserData? getVendorFromId(String? id) {
    return vendors.firstWhereOrNull((e) => e.id == id);
  }

  FilterUserData? getVendorFromName(String? name) {
    return vendors.firstWhereOrNull((e) => e.name == name);
  }
}
