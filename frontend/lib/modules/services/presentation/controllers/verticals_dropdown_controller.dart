import 'package:get/get.dart';
import 'package:taxzilla_app/modules/services/domain/entities/vertical.dart';
import 'package:taxzilla_app/modules/services/domain/usecases/vertical/vertical_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';

class VerticalsDropdownController extends GetxController {
  final VerticalUsecase _verticalUsecase;

  RxList<Vertical> verticals = <Vertical>[].obs;
  RxBool isFetchingVerticals = false.obs;

  VerticalsDropdownController(this._verticalUsecase);

  @override
  void onInit() {
    super.onInit();

    getVerticals();
  }

  void getVerticals() async {
    if (isFetchingVerticals.value) return;

    isFetchingVerticals.value = true;

    final DataResponse<List<Vertical>> response =
        await _verticalUsecase.getVerticals(
      sortOrder: 'asc',
      sortBy: SortBy.nameBy.id,
      isActive: true,
    );

    isFetchingVerticals.value = false;
    verticals.value = response.data ?? [];
  }

  Vertical? getVerticalFromId(String? id) {
    if (id == null) return null;

    int maxRetries = 1;
    int attempt = 0;

    Vertical? vertical;

    while (attempt <= maxRetries) {
      vertical = verticals.firstWhereOrNull((e) => e.id == id);

      if (vertical != null) return vertical;

      if (attempt == maxRetries) break;

      attempt++;
    }

    return vertical;
  }

  Vertical? getVerticalFromName(String? name) {
    if (name == null) return null;

    int maxRetries = 1;
    int attempt = 0;

    Vertical? vertical;

    while (attempt <= maxRetries) {
      vertical = verticals
          .firstWhereOrNull((e) => e.name?.toLowerCase() == name.toLowerCase());

      if (vertical != null) return vertical;

      if (attempt == maxRetries) break;

      attempt++;
    }

    return vertical;
  }
}
