import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/domain/entities/industry.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/industry/industry_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';

class IndustriesDropdownController extends GetxController {
  final IndustryUsecase _industryUsecase;

  RxList<Industry> industries = <Industry>[].obs;
  RxBool isFetchingIndustries = false.obs;
  RxBool isPermissionDenied = false.obs;

  IndustriesDropdownController(this._industryUsecase);

  @override
  void onInit() {
    super.onInit();

    getIndustries();
  }

  void getIndustries() async {
    if (isFetchingIndustries.value) return;

    isFetchingIndustries.value = true;

    final DataResponse<List<Industry>> response =
        await _industryUsecase.getIndustries(
      sortOrder: 'asc',
      sortBy: SortBy.nameBy.id,
      isActive: true,
    );

    isPermissionDenied.value = response.status.isPermissionDenied;
    industries.value = response.data ?? [];
    isFetchingIndustries.value = false;
  }

  Industry? getIndustryFromId(String? id) {
    return industries.firstWhereOrNull((e) => e.id == id);
  }
}
