import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/scroll_controller.dart';

class MobileDrawer extends StatelessWidget {
  MobileDrawer({super.key});

  final ScrollPageController scrollController =
      Get.find<ScrollPageController>();

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Obx(
        () => ListView(
          padding: EdgeInsets.only(top: 60),
          children: [
            _drawerItem(
              context,
              'About',
              scrollController.aboutKey,
              SectionType.about,
            ),
            _drawerItem(
              context,
              'Experience',
              scrollController.experienceKey,
              SectionType.experience,
            ),
            _drawerItem(
              context,
              'Projects',
              scrollController.projectKey,
              SectionType.projects,
            ),
            _drawerItem(
              context,
              'Contact',
              scrollController.contactKey,
              SectionType.contact,
            ),
          ],
        ),
      ),
    );
  }

  Widget _drawerItem(
    BuildContext context,
    String title,
    GlobalKey? key,
    SectionType section,
  ) {
    final isActive = scrollController.currentSection.value == section;
    return ListTile(
      selected: isActive,
      selectedTileColor: Theme.of(context).colorScheme.primary.withAlpha(01),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      leading: isActive ? Icon(Icons.circle, size: 8) : SizedBox(width: 8),
      onTap: () {
        Navigator.pop(context);
        if (key != null) {
          scrollController.scrollTo(key, section);
        }
      },
    );
  }
}
