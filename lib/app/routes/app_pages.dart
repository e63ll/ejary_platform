import 'package:get/get.dart';

import '../../features/auth/views/login_page.dart';
import '../../features/auth/views/register_page.dart';
import '../../features/home/views/home_page.dart';
import '../../features/home/views/property_details_page.dart';
import '../../features/main/views/main_page.dart';
import '../../features/splash/views/splash_page.dart';
import '../bindings/details_binding.dart';
import '../bindings/home_binding.dart';
import '../middlewares/auth_middleware.dart';
import 'app_routes.dart';

/// All application routes with their bindings and middlewares.
class AppPages {
  static final List<GetPage> pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashPage(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginPage(),
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterPage(),
    ),
    GetPage(
      name: AppRoutes.main,
      page: () => const MainPage(),
      binding: HomeBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: AppRoutes.details,
      page: () => const PropertyDetailsPage(),
      binding: DetailsBinding(),
      middlewares: [AuthMiddleware()],
    ),
  ];
}
