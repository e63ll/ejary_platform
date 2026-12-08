import 'package:get/get.dart';

/// Reusable form validators returning localized error messages.
class Validators {
  static String? required(String? value) {
    if (value == null || value.trim().isEmpty) return 'fieldRequired'.tr;
    return null;
  }

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) return 'fieldRequired'.tr;
    if (!RegExp(r'^[\w.+-]+@[\w-]+\.[\w.]+$').hasMatch(value.trim())) {
      return 'invalidEmail'.tr;
    }
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) return 'fieldRequired'.tr;
    if (value.length < 6) return 'passwordTooShort'.tr;
    return null;
  }
}
