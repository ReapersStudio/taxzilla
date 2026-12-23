import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_workers/utils/debouncer.dart';
import 'package:taxzilla_app/modules/options/domain/entities/vendor_type.dart';
import 'package:taxzilla_app/modules/options/domain/entities/vendor_type_data.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/vendor_types/vendor_types_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';

class VendorTypesDropdownController extends GetxController {
  final VendorTypesUsecase _vendortypeUseCase;

  RxList<VendorType> vendorTypes = <VendorType>[].obs;
  RxBool isFetchingVendorTypes = false.obs;

  Rx<TextFieldState> vendorTypeState = TextFieldState().obs;

  final Debouncer _debouncer = Debouncer(delay: 200.milliseconds);

  VendorTypesDropdownController(
    this._vendortypeUseCase,
  );

  @override
  void onInit() {
    super.onInit();
    getVendorTypes();
  }

  VendorType? getVendorTypeFromId(String? id) {
    vendorTypeState.clear();
    return vendorTypes.firstWhereOrNull((e) => e.id == id);
  }

  Future<List<VendorType>> getVendorTypes({String? name, int? limit}) async {
    isFetchingVendorTypes.value = true;

    final DataResponse<VendorTypeData> response =
        await _vendortypeUseCase.getVendorTypes(
      sortOrder: 'asc',
      sortBy: SortBy.nameBy.id,
      isActive: true,
      name: name,
      limit: limit ?? 20,
    );

    if (response.status.isNotSuccess) {
      isFetchingVendorTypes.value = false;
      return [];
    }

    isFetchingVendorTypes.value = false;
    vendorTypes.value = response.data?.items ?? [];
    return response.data?.items ?? [];
  }

  void onChangedVendorTypeToDropdown(String? value) {
    _debouncer.call(() => getVendorTypes(name: value));
  }
}
