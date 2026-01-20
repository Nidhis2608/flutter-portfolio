import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/scroll_controller.dart';
import '../controllers/theme_controller.dart';
import '../widgets/about_section.dart';
import '../widgets/contact_section.dart';
import '../widgets/experience_section.dart';
import '../widgets/footer.dart';
import '../widgets/mobile_drawer.dart';
import '../widgets/project_section.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;
    final themeController = Get.find<ThemeController>();
    final scrollController = Get.find<ScrollPageController>();

    return Scaffold(
      endDrawer: isMobile ? MobileDrawer() : null,
      appBar: AppBar(
        elevation: 0,
        title: Text('Nidhi Singh'),
        actions: [
          if (isMobile)
            Builder(
              builder: (context) => IconButton(
                icon: Icon(Icons.menu),
                onPressed: () {
                  Scaffold.of(context).openEndDrawer();
                },
              ),
            ),
          Obx(
            () => IconButton(
              onPressed: themeController.toggleTheme,
              icon: Icon(
                themeController.isDark.value
                    ? Icons.light_mode
                    : Icons.dark_mode,
              ),
            ),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 1200),
          child: SingleChildScrollView(
            controller: scrollController.scrollController,
            physics: BouncingScrollPhysics(),
            child: Column(
              children: [
                Container(
                  key: scrollController.aboutKey,
                  child: AboutSection(),
                ),
                Container(
                  key: scrollController.experienceKey,
                  child: ExperienceSection(),
                ),
                Container(
                  key: scrollController.projectKey,
                  child: ProjectSection(),
                ),
                Container(
                  key: scrollController.contactKey,
                  child: ContactSection(),
                ),
                FooterSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
