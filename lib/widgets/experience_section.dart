import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/experience_controller.dart';
import '../core/responsive.dart';
import 'experience_card.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ExperienceController>();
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
            'Experience',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontSize: 32),
          ),

          SizedBox(height: 40),

          Obx(
            () => Column(
              children: controller.experience
                  .map(
                    (exp) => Padding(
                      padding: EdgeInsetsGeometry.only(bottom: 24),
                      child: ExperienceCard(experience: exp),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
