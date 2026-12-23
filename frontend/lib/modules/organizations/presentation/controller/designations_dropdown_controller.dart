import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_workers/utils/debouncer.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/designation.dart';
import 'package:taxzilla_app/modules/organizations/domain/usecases/designations/designations_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';

class DesignationsDropdownController extends GetxController {
  final DesignationsUsecase _designationsUsecase;

  RxList<Designation> designations = <Designation>[].obs;
  RxBool isFetchingDesignations = false.obs;

  final Debouncer _debouncer = Debouncer(delay: 200.milliseconds);

  DesignationsDropdownController(this._designationsUsecase);

  @override
  void onInit() {
    super.onInit();
    getDesignations();
  }

  Future<void> getDesignations({String? name, int limit = 30}) async {
    isFetchingDesignations.value = true;

    final DataResponse<List<Designation>> response =
        await _designationsUsecase.getDesignations(
            sortOrder: 'asc', sortBy: SortBy.nameBy.id, isActive: true);

    designations.value = response.data ?? [];
    isFetchingDesignations.value = false;
  }

  void onChangeDesignationDropdown(String? value) {
    _debouncer.call(() => getDesignations(name: value));
  }

  Designation? getDesignationFromId(String? id) {
    return designations.firstWhereOrNull((e) => e.id == id);
  }

  Designation? getDesignationFromName(String? name) {
    return designations.firstWhereOrNull((e) => e.name == name);
  }
}
