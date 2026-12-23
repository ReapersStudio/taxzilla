import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:taxzilla_app/modules/services/domain/entities/service.dart';
import 'package:taxzilla_app/modules/services/domain/entities/vertical.dart';

class ServiceTextfields {
  TextFieldState verticalState;
  Vertical? selectedVertical;

  TextFieldState serviceState;
  Service? selectedService;

  TextFieldState serviceForState;
  TextFieldState serviceRemarkState;

  ServiceTextfields({
    this.selectedService,
    this.selectedVertical,
    required this.serviceState,
    required this.verticalState,
    required this.serviceForState,
    required this.serviceRemarkState,
  });

  bool get isHaveData => selectedService != null && selectedVertical != null;
}
