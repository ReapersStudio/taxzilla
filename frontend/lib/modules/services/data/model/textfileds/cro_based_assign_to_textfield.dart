import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:taxzilla_app/modules/services/data/model/request/service/cro_based_assign.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';

class CroBasedAssignToTextfield {
  TextFieldState croState;
  TextFieldState proState;
  FilterUserData? cro;
  FilterUserData? pro;

  CroBasedAssignToTextfield({
    required this.croState,
    required this.proState,
    this.cro,
    this.pro,
  });
}

extension CroBasedAssignToConvertor on CroBasedAssignToTextfield {
  CroBasedAssign toCroBasedAssign() => CroBasedAssign(
      cro: cro?.id, pro: pro?.id, croName: cro?.name, proName: pro?.name);
}
