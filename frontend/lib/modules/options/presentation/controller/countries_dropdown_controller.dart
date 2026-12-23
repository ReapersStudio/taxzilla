import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/domain/entities/country.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/countries/countries_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';

class CountriesDropdownController extends GetxController {
  final CountriesUseCase _countriesUseCase;

  RxList<Country> countries = <Country>[].obs;
  RxBool isFetchingCountries = false.obs;
  RxBool isPermissionDenied = false.obs;

  CountriesDropdownController(this._countriesUseCase);

  @override
  void onInit() {
    super.onInit();
    getCountries();
  }

  Future<void> getCountries() async {
    if (isFetchingCountries.value) return;
    isFetchingCountries.value = true;

    final DataResponse<List<Country>> response =
        await _countriesUseCase.getCountries(
      sortOrder: 'asc',
      sortBy: SortBy.nameBy.id,
      isActive: true,
    );

    isPermissionDenied.value = response.status.isPermissionDenied;

    isFetchingCountries.value = false;
    countries.value = response.data ?? [];
  }

  Country? getCountryFromId(String? id) {
    return countries.firstWhereOrNull((e) => e.id == id);
  }
}
