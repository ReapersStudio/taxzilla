import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/domain/entities/sub_industry.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/sub_industry/sub_industry_usecase.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';

class SubIndustriesDropdownController extends GetxController {
  final SubIndustryUsecase _subIndustryUsecase;
  final EventService _eventService;

  RxList<SubIndustry> subIndustries = <SubIndustry>[].obs;
  RxBool isFetchingSubIndustries = false.obs;
  RxBool isPermissionDenied = false.obs;

  SubIndustriesDropdownController(this._subIndustryUsecase, this._eventService);

  @override
  void onInit() {
    super.onInit();

    _eventService.listenEventWithData(AppEvents.getSubIndustriesOfIndustry,
        (data) {
      if (data is! String?) return;

      String? industry = data;

      getSubIndustries(industry: industry);
    });

    getSubIndustries();
  }

  Future<void> getSubIndustries({String? industry}) async {
    if (isFetchingSubIndustries.value) return;
    isFetchingSubIndustries(true);

    final response = await _subIndustryUsecase.getSubIndustries(
      industries: industry == null ? null : [industry],
      sortOrder: 'asc',
      sortBy: SortBy.nameBy.id,
      isActive: true,
    );

    isPermissionDenied.value = response.status.isPermissionDenied;

    isFetchingSubIndustries.value = false;
    subIndustries.value = response.data ?? [];
  }

  SubIndustry? getSubIndustryFromId(String? id) {
    return subIndustries.firstWhereOrNull((state) => state.id == id);
  }
}
