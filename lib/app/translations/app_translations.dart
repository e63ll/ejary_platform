import 'package:get/get.dart';

import 'ar_sa.dart';
import 'en_us.dart';

/// GetX translations container (English + Arabic).
class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'en_US': enUS,
        'ar_SA': arSA,
      };
}
