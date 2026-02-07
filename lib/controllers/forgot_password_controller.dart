import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_utils/src/get_utils/get_utils.dart';
import 'package:get/state_manager.dart';
import 'package:wave_chat/services/auth_service.dart';

class ForgotPasswordController extends GetxController {
  final AuthService _authService = AuthService();
  final TextEditingController emailController = TextEditingController();
  final GlobalKey<FormState> fromKey = GlobalKey<FormState>();
  final RxBool _isLoading = false.obs;
  final RxString _error = ''.obs;
  final RxBool _emailSent = false.obs;

  bool get isLoading => _isLoading.value;
  String get error => _error.value;
  bool get emailSent => _emailSent.value;

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }

  Future<void> sentPasswordResetEmail() async {
    if (!fromKey.currentState!.validate()) return;

    try {
      _isLoading.value = true;
      _error.value = '';

      await _authService.sendPasswordResetEmail(emailController.text.trim());

      _emailSent.value = true;
      Get.snackbar(
        'Succes',
        'Password reset was to to your ${emailController.text}',
        backgroundColor: Colors.green.withOpacity(0.1),
        colorText: Colors.lightGreen,
        duration: Duration(seconds: 4),
      );
    } catch (e) {
      _error.value = e.toString();
      Get.snackbar(
        'Error',
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.redAccent,
        duration: Duration(seconds: 4),
      );
    } finally {
      _isLoading.value = false;
    }
  }

  void goBackToLogin() {
    Get.back();
  }

  void resendEmail() {
    _emailSent.value = false;
    sentPasswordResetEmail();
  }

  String? validateEmail(String? value) {
    if (value?.isEmpty ?? true) {
      return 'Please Enter your Email';
    }
    if (!GetUtils.isEmail(value!)) {
      return 'Please enter a Vaild email';
    }
    return null;
  }

  void _clearError() {
    _error.value = '';
  }
}
