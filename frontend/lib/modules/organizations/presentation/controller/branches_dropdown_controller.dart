import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_workers/utils/debouncer.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/branch.dart';
import 'package:taxzilla_app/modules/organizations/domain/usecases/branches/branches_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';

class BranchesDropdownController extends GetxController {
  final BranchesUsecase _branchesUsecase;

  RxList<Branch> branches = <Branch>[].obs;
  RxBool isFetchingBranches = false.obs;

  final Debouncer _debouncer = Debouncer(delay: 200.milliseconds);

  BranchesDropdownController(this._branchesUsecase);

  @override
  void onInit() {
    super.onInit();
    getBranches();
  }

  Future<void> getBranches(
      {String? name,
      String? country,
      String? state,
      String? district,
      int limit = 10}) async {
    isFetchingBranches.value = true;

    final DataResponse<List<Branch>> response =
        await _branchesUsecase.getBranches(
      countries: country != null ? [country] : null,
      states: state != null ? [state] : null,
      districts: district != null ? [district] : null,
      sortOrder: 'asc',
      sortBy: SortBy.nameBy.id,
      isActive: true,
    );

    branches.value = response.data ?? [];
    isFetchingBranches.value = false;
  }

  void onChangeBranchDropdown(String? name,
      {String? country, String? state, String? district}) {
    _debouncer.call(() => getBranches(
        name: name, country: country, district: district, state: state));
  }

  Branch? getBranchFromId(String? id) {
    return branches.firstWhereOrNull((e) => e.id == id);
  }

  Branch? getBranchFromName(String? name) {
    return branches.firstWhereOrNull((e) => e.name == name);
  }
}
