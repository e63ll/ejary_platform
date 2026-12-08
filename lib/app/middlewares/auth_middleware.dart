import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/services/storage_service.dart';
import '../routes/app_routes.dart';

/// Route guard: redirects unauthenticated users to the login screen.
/// Applied to protected routes (main shell + property details).
class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    final storage = Get.find<StorageService>();
    if (storage.token == null) {
      return const RouteSettings(name: AppRoutes.login);
    }
    return null;
  }
}
