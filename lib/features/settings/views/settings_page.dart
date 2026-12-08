import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/settings_controller.dart';

/// Settings screen — dark/light theme toggle and AR/EN language selection.
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SettingsController>();

    return Scaffold(
      appBar: AppBar(title: Text('settings'.tr)),
      body: Obx(
        () => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            SwitchListTile(
              title: Text('theme'.tr),
              subtitle: Text(
                controller.isDark.value ? 'darkMode'.tr : 'lightMode'.tr,
              ),
              value: controller.isDark.value,
              onChanged: controller.toggleTheme,
            ),
            const Divider(),
            ListTile(
              title: Text('language'.tr),
              subtitle: Text(
                controller.localeCode.value == 'ar'
                    ? 'arabic'.tr
                    : 'english'.tr,
              ),
            ),
            RadioListTile<String>(
              title: Text('english'.tr),
              value: 'en',
              groupValue: controller.localeCode.value,
              onChanged: (value) => controller.changeLanguage(value!),
            ),
            RadioListTile<String>(
              title: Text('arabic'.tr),
              value: 'ar',
              groupValue: controller.localeCode.value,
              onChanged: (value) => controller.changeLanguage(value!),
            ),
          ],
        ),
      ),
    );
  }
}
