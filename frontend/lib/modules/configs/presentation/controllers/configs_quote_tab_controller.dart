import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/configs/domain/entities/configs.dart';
import 'package:taxzilla_app/modules/configs/domain/usecases/configs_usecase.dart';
import 'package:taxzilla_app/modules/configs/presentation/controllers/configs_controller.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class ConfigsQuoteTabController extends GetxController {
  final ConfigsUsecase _configsUsecase;
  final ConfigsController _configsController;
  final EventService _eventService;

  Rx<TextFieldState> quoteState = TextFieldState().obs;
  RxBool isUpdatingQuotes = false.obs;
  RxBool isInitializing = false.obs;

  ConfigsQuoteTabController(
    this._configsUsecase,
    this._configsController,
    this._eventService,
  );

  @override
  void onInit() {
    super.onInit();
    _eventService.listenEvent(AppEvents.configsFetched, () => setQuote());
  }

  void updateQuote() async {
    if (isUpdatingQuotes.value) return;

    if (quoteState.text.isEmpty) {
      quoteState.error(TrConstants.quoteCannotBeEmpty.tr);
      return;
    }
    quoteState.clearError();

    isUpdatingQuotes.value = true;

    DataResponse<Configs> response =
        await _configsUsecase.updateQuote(quoteState.text);

    if (response.status.isNotSuccess) {
      isUpdatingQuotes.value = false;
      Get.context?.showError('Update Quote', message: response.message);
      return;
    }

    _eventService.addEvent(AppEvents.configsUpdated);
    Get.context?.showSuccess(response.message);
    isUpdatingQuotes.value = false;
  }

  void setQuote() {
    isInitializing.value = true;
    quoteState.value.controller.text =
        _configsController.configs?.value.quoteOfTheDay ?? '';
    isInitializing.value = false;
  }
}
