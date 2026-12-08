import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/services/storage_service.dart';

/// Settings controller — dark/light theme and AR/EN language,
/// both persisted in GetStorage.
class SettingsController extends GetxController {
  final StorageService storage;

  SettingsController(this.storage);

  final RxBool isDark = false.obs;
  final RxString localeCode = 'en'.obs;

  @override
  void onInit() {
    super.onInit();
    isDark.value = storage.isDarkTheme;
    localeCode.value = storage.localeCode;
  }

  void toggleTheme(bool value) {
    isDark.value = value;
    storage.saveTheme(value);
    Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
  }

  void changeLanguage(String code) {
    localeCode.value = code;
    storage.saveLocale(code);
    Get.updateLocale(
      code == 'ar' ? const Locale('ar', 'SA') : const Locale('en', 'US'),
    );
  }
}
