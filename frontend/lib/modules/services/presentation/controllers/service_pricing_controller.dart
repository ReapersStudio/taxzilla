import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/services/data/model/pricing_textfields.dart';
import 'package:taxzilla_app/modules/services/domain/entities/service_pricing.dart';
import 'package:taxzilla_app/modules/services/domain/resources/currency.dart';
import 'package:taxzilla_app/modules/services/domain/usecases/service/service_usecase.dart';
import 'package:taxzilla_app/modules/services/presentation/controllers/service_controller.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class ServicePricingController extends GetxController {
  final ServiceUsecase _serviceUsecase;
  final ServiceController _serviceController;
  final EventService _eventService;

  RxBool isInitializing = false.obs;
  RxBool isUpdatingService = false.obs;

  RxList<PricingTextFields> fees = <PricingTextFields>[].obs;
  late Rx<PricingTextFields> serviceCharge;
  late Rx<PricingTextFields> totalAmount;

  Rx<Currency> selectedServiceChargeCurrency = Currency.rupees.obs;
  Rx<Currency> selectedTotalAmountCurrency = Currency.rupees.obs;

  ServicePricing? get pricing => _serviceController.service?.value.pricing;

  ServicePricingController(
    this._serviceUsecase,
    this._serviceController,
    this._eventService,
  );

  @override
  void onInit() {
    super.onInit();

    addTotalAmountTextFields();
    addServiceChargeTextFields();
    setServicePricing();
  }

  void setServicePricing() {
    fees.value = _serviceController.service?.value.pricing?.toFees() ?? [];
    if (fees.isEmpty) addFeesTextField();

    if (_serviceController.service?.value.pricing?.serviceCharge != null) {
      serviceCharge.value = _serviceController
          .service!.value.pricing!.serviceCharge!.toPricingTextFields;
    }

    if (_serviceController.service?.value.pricing?.totalAmount != null) {
      totalAmount.value = _serviceController
          .service!.value.pricing!.totalAmount!.toPricingTextFields;
    }
  }

  bool get _isUpdatePricingValid {
    if (_serviceController.service == null) {
      Get.context?.showError('Unable to find Service!');
      return false;
    }

    return _isFeesValid && _isServiceChargeValid && _isTotalAmountValid;
  }

  bool get _isServiceChargeValid {
    isInitializing.value = true;
    if (serviceCharge.value.nameState.controller.text.isEmpty) {
      serviceCharge.value.nameState.errorText =
          TrConstants.nameCannotBeEmpty.tr;
      serviceCharge.value.nameState.focusNode.requestFocus();
      isInitializing.value = false;

      return false;
    }
    serviceCharge.value.nameState.errorText = null;

    if (serviceCharge.value.originalAmountState.controller.text.isEmpty) {
      serviceCharge.value.originalAmountState.errorText =
          'Original Amount Cannot be empty';
      serviceCharge.value.originalAmountState.focusNode.requestFocus();
      isInitializing.value = false;

      return false;
    }
    serviceCharge.value.originalAmountState.errorText = null;

    if (serviceCharge.value.currentAmountState.controller.text.isEmpty) {
      serviceCharge.value.currentAmountState.errorText =
          'Current Amount Cannot be empty';
      serviceCharge.value.currentAmountState.focusNode.requestFocus();
      isInitializing.value = false;

      return false;
    }
    serviceCharge.value.currentAmountState.errorText = null;

    isInitializing.value = false;
    return true;
  }

  bool get _isTotalAmountValid {
    isInitializing.value = true;
    if (totalAmount.value.nameState.controller.text.isEmpty) {
      totalAmount.value.nameState.errorText = TrConstants.nameCannotBeEmpty.tr;
      totalAmount.value.nameState.focusNode.requestFocus();
      isInitializing.value = false;

      return false;
    }
    totalAmount.value.nameState.errorText = null;

    if (totalAmount.value.originalAmountState.controller.text.isEmpty) {
      totalAmount.value.originalAmountState.errorText =
          'Original Amount Cannot be empty';
      totalAmount.value.originalAmountState.focusNode.requestFocus();
      isInitializing.value = false;

      return false;
    }
    totalAmount.value.originalAmountState.errorText = null;

    if (totalAmount.value.currentAmountState.controller.text.isEmpty) {
      totalAmount.value.currentAmountState.errorText =
          'Current Amount Cannot be empty';
      totalAmount.value.currentAmountState.focusNode.requestFocus();
      isInitializing.value = false;

      return false;
    }
    totalAmount.value.currentAmountState.errorText = null;

    isInitializing.value = false;
    return true;
  }

  void updatePricing() async {
    if (isUpdatingService.value || !_isUpdatePricingValid) return;

    isUpdatingService.value = true;

    final response = await _serviceUsecase.updateServicePricing(
      id: _serviceController.service!.value.id,
      serviceCharge: serviceCharge.value.toPrice(),
      totalAmount: totalAmount.value.toPrice(),
      fees: fees.map((e) => e.toPrice()).toList(),
    );

    if (response.status.isNotSuccess) {
      isUpdatingService.value = false;
      return Get.context?.showError(response.message ?? '');
    }

    isUpdatingService.value = false;
    _eventService.addEvent(AppEvents.serviceUpdated);
    return Get.context?.showSuccess(response.message ?? '');
  }

  bool get _isFeesValid {
    bool isValid = false;
    for (var i = 0; i < fees.length; i++) {
      isInitializing.value = true;
      if (fees[i].nameState.controller.text.isEmpty) {
        fees[i].nameState.errorText = TrConstants.nameCannotBeEmpty.tr;
        fees[i].nameState.focusNode.requestFocus();
        isInitializing.value = false;

        return false;
      }
      fees[i].nameState.errorText = null;

      if (fees[i].originalAmountState.controller.text.isEmpty) {
        fees[i].originalAmountState.errorText =
            'Original Amount Cannot be empty';
        fees[i].originalAmountState.focusNode.requestFocus();
        isInitializing.value = false;

        return false;
      }
      fees[i].originalAmountState.errorText = null;

      if (fees[i].currentAmountState.controller.text.isEmpty) {
        fees[i].currentAmountState.errorText = 'Current Amount Cannot be empty';
        fees[i].currentAmountState.focusNode.requestFocus();
        isInitializing.value = false;

        return false;
      }
      fees[i].currentAmountState.errorText = null;

      isInitializing.value = false;
      isValid = true;
      continue;
    }

    isInitializing.value = false;
    return isValid;
  }

  void addFeesTextField() {
    if (fees.isNotEmpty && !_isFeesValid) return;

    fees.add(PricingTextFields(
      nameState: TextFieldState(),
      currencyState: TextFieldState(),
      currency: selectedServiceChargeCurrency.value,
      originalAmountState: TextFieldState(),
      currentAmountState: TextFieldState(),
      discountNameState: TextFieldState(),
      gstState: TextFieldState(),
      isGstIncluded: false,
    ));
  }

  void removeFeesTextField(int index) {
    fees.removeAt(index);
  }

  void addServiceChargeTextFields() {
    serviceCharge = PricingTextFields(
      nameState: TextFieldState(),
      currencyState: TextFieldState(),
      currency: selectedServiceChargeCurrency.value,
      originalAmountState: TextFieldState(),
      currentAmountState: TextFieldState(),
      discountNameState: TextFieldState(),
      gstState: TextFieldState(),
      isGstIncluded: false,
    ).obs;
  }

  void addTotalAmountTextFields() {
    totalAmount = PricingTextFields(
      nameState: TextFieldState(),
      currencyState: TextFieldState(),
      currency: selectedTotalAmountCurrency.value,
      originalAmountState: TextFieldState(),
      currentAmountState: TextFieldState(),
      discountNameState: TextFieldState(),
      gstState: TextFieldState(),
      isGstIncluded: false,
    ).obs;
  }

  void onChangeServiceChargeGstIncluded(bool? value) {
    isInitializing.value = true;
    serviceCharge.value.isGstIncluded = value ?? false;
    isInitializing.value = false;
  }

  void onSelectServiceChargeCurrency(String? id) {
    final currency = id.toCurrency() ?? Currency.rupees;

    isInitializing.value = true;
    serviceCharge.value.currencyState.controller.text = currency.name;
    serviceCharge.value.currency = currency;
    isInitializing.value = false;
  }

  void onSelectTotalAmountCurrency(String? id) {
    final currency = id.toCurrency() ?? Currency.rupees;

    isInitializing.value = true;
    totalAmount.value.currencyState.controller.text = currency.name;
    totalAmount.value.currency = currency;
    isInitializing.value = false;
  }

  void onChangeTotalAmountGstIncluded(bool? value) {
    isInitializing.value = true;
    totalAmount.value.isGstIncluded = value ?? false;
    isInitializing.value = false;
  }

  void onChangeFeesGstIncluded(bool? value, int index) {
    if (index > fees.length - 1) return;

    isInitializing.value = true;
    fees[index].isGstIncluded = value ?? false;
    isInitializing.value = false;
  }

  void onChangeFeesCurrency(String? id, int index) {
    if (index > fees.length - 1) return;

    final currency = id.toCurrency() ?? Currency.rupees;

    isInitializing.value = true;
    fees[index].currencyState.controller.text = currency.name;
    fees[index].currency = currency;
    isInitializing.value = false;
  }

  void onChangedCurrentAmount(String? val) {
    if (val == null || val.isEmpty) return;
    final amount = int.tryParse(val);

    if (amount == null) return;

    isInitializing.value = true;
    totalAmount.value.currentAmountState.controller.text =
        ((fees.totalCurrentAmount ?? 0) + amount).toString();
    isInitializing.value = false;
  }

  void onChangedOriginalAmount(String? val) {
    if (val == null || val.isEmpty) return;
    final amount = int.tryParse(val);

    if (amount == null) return;

    isInitializing.value = true;
    totalAmount.value.originalAmountState.controller.text =
        ((fees.totalOriginalAmount ?? 0) + amount).toString();
    isInitializing.value = false;
  }
}
