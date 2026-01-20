import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:portfolio/widgets/project_card.dart';

import '../controllers/project_controller.dart';
import '../core/responsive.dart';

class ProjectSection extends StatelessWidget {
  const ProjectSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProjectController>();

    int crossAxisCount = 1;
    if (Responsive.isTablet(context)) crossAxisCount = 2;
    if (Responsive.isDesktop(context)) crossAxisCount = 3;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.isMobile(context) ? 24 : 80,
        vertical: 32,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Projects',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontSize: 32),
          ),

          const SizedBox(height: 40),
          Obx(() {
            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: controller.projects.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 24,
                mainAxisSpacing: 24,
                mainAxisExtent: Responsive.isDesktop(context)
                    ? 460
                    : Responsive.isTablet(context)
                    ? 480
                    : 520,
              ),
              itemBuilder: (context, index) {
                return ProjectCard(project: controller.projects[index]);
              },
            );
          }),
        ],
      ),
    );
  }
}
