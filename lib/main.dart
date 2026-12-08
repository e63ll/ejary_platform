import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'app/bindings/initial_binding.dart';
import 'app/routes/app_pages.dart';
import 'app/routes/app_routes.dart';
import 'app/translations/app_translations.dart';
import 'core/services/storage_service.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_service.dart';

/// Entry point — initializes GetStorage, then runs the app.
/// The persisted theme & locale are restored on every launch.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  final storage = StorageService();
  runApp(MyApp(storage: storage));
}

class MyApp extends StatelessWidget {
  final StorageService storage;

  const MyApp({super.key, required this.storage});

  @override
  Widget build(BuildContext context) {
    final themeService = ThemeService(storage);
    return GetMaterialApp(
      title: 'Ejary',
      debugShowCheckedModeBanner: false,
      translations: AppTranslations(),
      locale: storage.localeCode == 'ar'
          ? const Locale('ar', 'SA')
          : const Locale('en', 'US'),
      fallbackLocale: const Locale('en', 'US'),
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeService.themeMode,
      initialRoute: AppRoutes.splash,
      initialBinding: InitialBinding(storage),
      getPages: AppPages.pages,
    );
  }
}
