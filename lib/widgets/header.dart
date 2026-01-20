import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/scroll_controller.dart';
import '../core/responsive.dart';

class Header extends StatelessWidget {
  Header({super.key});

  final ScrollPageController scrollController =
      Get.find<ScrollPageController>();

  Widget _navButton(String title, VoidCallback onTap) {
    return TextButton(
      onPressed: onTap,
      child: Text(title, style: TextStyle(fontSize: 16)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24),
      height: 70,
      child: Row(
        children: [
          Text(
            'Nidhi',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Spacer(),
          if (!isMobile) ...[
            _navButton(
              'About',
              () => scrollController.scrollTo(
                scrollController.aboutKey,
                SectionType.about,
              ),
            ),
            _navButton(
              'Experience',
              () => scrollController.scrollTo(
                scrollController.experienceKey,
                SectionType.experience,
              ),
            ),
            _navButton(
              'Projects',
              () => scrollController.scrollTo(
                scrollController.projectKey,
                SectionType.projects,
              ),
            ),
            _navButton(
              'Contact',
              () => scrollController.scrollTo(
                scrollController.contactKey,
                SectionType.contact,
              ),
            ),
            _navButton('Resume', () {}),
          ],
          // else
          //   Builder(
          //     builder: (context) => IconButton(
          //       onPressed: () {
          //         Scaffold.of(context).openEndDrawer();
          //       },
          //       icon: Icon(Icons.menu),
          //     ),
          //   ),
        ],
      ),
    );
  }
}
