import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:portfolio/pages/home_page.dart';

import 'config/app_theme.dart';
import 'controllers/theme_controller.dart';

class Portfolio extends StatelessWidget {
  const Portfolio({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    return Obx(
      () => GetMaterialApp(
        title: 'Nidhi | Portfolio',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: themeController.isDark.value
            ? ThemeMode.dark
            : ThemeMode.light,
        home: HomePage(),
      ),
    );
  }
}
