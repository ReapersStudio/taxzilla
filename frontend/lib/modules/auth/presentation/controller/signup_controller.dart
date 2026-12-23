import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:taxzilla_app/modules/auth/domain/usecases/auth/auth_usecase.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_routes.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class SignupController extends GetxController {
  final AuthUsecase _authUsecase;

  SignupController(this._authUsecase);

  final Rx<TextFieldState> firstNameState = TextFieldState().obs;
  final Rx<TextFieldState> lastNameState = TextFieldState().obs;
  final Rx<TextFieldState> emailState = TextFieldState().obs;
  final Rx<TextFieldState> dobState = TextFieldState().obs;
  final Rx<TextFieldState> countryCodeState = TextFieldState().obs;
  final Rx<TextFieldState> phoneNumberState = TextFieldState().obs;
  final Rx<TextFieldState> passwordState = TextFieldState().obs;
  final Rx<TextFieldState> userTypeDropdownState = TextFieldState().obs;
  final RxString userType = 'employee'.obs;

  final List<LabeledDropdownValue> userTypeItems = [
    LabeledDropdownValue(id: 'employee', name: 'Employee'),
    LabeledDropdownValue(id: 'agent', name: 'Agent'),
    LabeledDropdownValue(id: 'client', name: 'Client'),
    LabeledDropdownValue(id: 'jobSeeker', name: 'Job Seeker'),
    LabeledDropdownValue(id: 'vendor', name: 'Vendor'),
    LabeledDropdownValue(id: 'staff', name: 'Staff'),
  ];

  final RxBool isRegistering = false.obs;
  final RxBool obscurePassword = true.obs;

  @override
  void onInit() {
    super.onInit();
    countryCodeState.value.controller.text = '91';
  }

  void togglePasswordVisibility() => obscurePassword.toggle();

  void onUserTypeChanged(String? value) {
    if (value != null) {
      userType.value = value;
    }
  }

  Future<void> selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 365 * 18)),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      dobState.value.controller.text = DateFormat('yyyy-MM-dd').format(picked);
    }
  }

  bool validate() {
    bool isValid = true;

    if (firstNameState.text.isEmpty) {
      firstNameState.error('First name is required');
      isValid = false;
    } else {
      firstNameState.clearError();
    }

    if (lastNameState.text.isEmpty) {
      lastNameState.error('Last name is required');
      isValid = false;
    } else {
      lastNameState.clearError();
    }

    if (emailState.text.isEmpty || !GetUtils.isEmail(emailState.text)) {
      emailState.error('Enter a valid email');
      isValid = false;
    } else {
      emailState.clearError();
    }

    if (dobState.text.isEmpty) {
      dobState.error('Date of birth is required');
      isValid = false;
    } else {
      dobState.clearError();
    }

    if (phoneNumberState.text.isEmpty) {
      phoneNumberState.error('Phone number is required');
      isValid = false;
    } else {
      phoneNumberState.clearError();
    }

    final password = passwordState.text;
    if (password.length < 8 ||
        !password.contains(RegExp(r'[A-Z]')) ||
        !password.contains(RegExp(r'[a-z]')) ||
        !password.contains(RegExp(r'[0-9]')) ||
        !password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      passwordState.error(
        'Password must have 8+ chars, 1 uppercase, 1 lowercase, 1 number, and 1 special char',
      );
      isValid = false;
    } else {
      passwordState.clearError();
    }

    if (!isValid) {
      Get.context?.showError(
        'Sign Up Failed',
        message: 'Please fix the highlighted fields and try again.',
      );
    }

    return isValid;
  }

  Future<void> register() async {
    if (!validate() || isRegistering.value) return;

    isRegistering.value = true;

    final response = await _authUsecase.register(
      firstName: firstNameState.text.trim(),
      lastName: lastNameState.text.trim(),
      email: emailState.text.trim(),
      dob: dobState.text.trim(),
      countryCode: countryCodeState.text.trim(),
      phoneNumber: phoneNumberState.text.trim(),
      userType: userType.value,
      password: passwordState.text,
    );

    isRegistering.value = false;

    if (response.status.isSuccess) {
      Get.context?.showSuccess('Registration successful!');
      Get.offNamed(AppRoutes.login);
    } else if (response.status.isConflict) {
      Get.context?.showError(
        'Sign Up Failed',
        message: 'Email or phone number already exists.',
      );
    } else {
      Get.context?.showError(
        'Sign Up Failed',
        message: response.message?.toString() ?? 'Please try again.',
      );
    }
  }
}
