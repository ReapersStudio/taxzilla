import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_workers/utils/debouncer.dart';
import 'package:taxzilla_app/modules/services/domain/entities/service.dart';
import 'package:taxzilla_app/modules/services/domain/usecases/service/service_usecase.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/paginated_response.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';

class ServicesDropdownController extends GetxController {
  final ServiceUsecase _serviceUsecase;
  final EventService _eventService;

  RxList<Service> services = <Service>[].obs;
  RxBool isFetchingServices = false.obs;
  RxInt totalServices = 0.obs;

  final Debouncer _debouncer = Debouncer(delay: 200.milliseconds);

  ServicesDropdownController(this._serviceUsecase, this._eventService);

  @override
  void onInit() {
    super.onInit();

    _eventService.listenEventWithData(AppEvents.getServicesOfVertical, (map) {
      Map<String, dynamic> data = map;
      String? vertical = data['vertical'];
      String? name = data['name'];

      services.value = [];
      getServices(name: name, vertical: vertical);
    });

    getServices();
  }

  Future<void> getServices({
    String? name,
    String? vertical,
    int limit = 30,
    bool isFromDropdown = false,
  }) async {
    if (isFetchingServices.value) return;

    if (!isFromDropdown && !isFetchingServices.value) {
      isFetchingServices.value = true;
    }

    final DataResponse<PaginatedResponse<Service>> response =
        await _serviceUsecase.getServices(
      sortOrder: 'asc',
      sortBy: SortBy.nameBy.id,
      isActive: true,
      limit: limit,
      name: name.isNullOrEmpty ? null : name,
      verticals: vertical.isNotNullOrBlank ? [vertical!] : null,
    );

    if (response.data?.items != null) {
      services.value = response.data?.items ?? [];
    }

    totalServices.value = response.data?.total ?? 0;
    isFetchingServices.value = false;

    if (services.length < totalServices.value) {
      getServices(limit: totalServices.value);
    }
  }

  Future<void> getService({String? id}) async {
    if (id == null) return;

    final DataResponse<Service> response =
        await _serviceUsecase.getServiceDetailsById(id);

    if (response.data != null) addToServices([response.data!]);
  }

  void addToServices(List<Service>? list) {
    if (list.isNullOrEmpty()) return;

    for (var service in list!) {
      if (services.any((e) => e.id == service.id)) continue;
      services.add(service);
    }
    isFetchingServices.value = false;
  }

  void onChangeServiceDropdown(String? value, {String? vertical}) {
    _debouncer.call(() => getServices(name: value, vertical: vertical));
  }

  Future<Service?> getServiceFromId(String? id) async {
    if (id == null) return null;

    int maxRetries = 1;
    int attempt = 0;

    Service? service;

    while (attempt <= maxRetries) {
      service = services.firstWhereOrNull((e) => e.id == id);
      if (service != null) return service;

      if (attempt == maxRetries) break;
      await getService(id: id);

      attempt++;
    }

    return service;
  }

  Future<Service?> getServiceFromName(String? name, {String? vertical}) async {
    if (name == null) return null;

    int maxRetries = 1;
    int attempt = 0;

    Service? service;

    while (attempt <= maxRetries) {
      service = services.firstWhereOrNull((e) => vertical != null
          ? e.vertical?.id == vertical &&
              e.name?.toLowerCase() == name.toLowerCase()
          : e.name?.toLowerCase() == name.toLowerCase());

      if (service != null) return service;

      if (attempt == maxRetries) break;
      if (services.length < totalServices.value) {
        await getServices(isFromDropdown: true, limit: totalServices.value);
      }

      attempt++;
    }

    return service;
  }

  Service? serviceFromName(String? name) {
    return services.firstWhereOrNull(
        (e) => e.name?.toLowerCase() == name?.trim().toLowerCase());
  }
}
