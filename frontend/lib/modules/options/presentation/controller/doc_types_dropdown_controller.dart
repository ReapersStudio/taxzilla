import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_workers/utils/debouncer.dart';
import 'package:taxzilla_app/modules/options/domain/entities/doc_type.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/doc_type/doc_type_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';

class DocTypesDropdownController extends GetxController {
  final DocTypeUsecase _docTypeUsecase;

  RxList<DocType> docTypes = <DocType>[].obs;
  RxBool isFetchingDocTypes = false.obs;

  final Debouncer _debouncer = Debouncer(delay: 200.milliseconds);

  DocTypesDropdownController(this._docTypeUsecase);

  @override
  void onInit() {
    super.onInit();

    getDocTypes();
  }

  Future<void> getDocTypes({String? name}) async {
    if (isFetchingDocTypes.value) return;

    isFetchingDocTypes.value = true;

    final DataResponse<List<DocType>> response =
        await _docTypeUsecase.getDocTypes(
      sortOrder: 'asc',
      sortBy: SortBy.nameBy.id,
      isActive: true,
      name: name.isNullOrEmpty ? null : name,
    );

    isFetchingDocTypes.value = false;
    docTypes.value = response.data ?? [];
  }

  void onChangedDocTypeToDropdown(String? value) {
    _debouncer.call(() => getDocTypes(name: value));
  }

  DocType? getDocTypeFromId(String? id) {
    return docTypes.firstWhereOrNull((element) => element.id == id);
  }
}
