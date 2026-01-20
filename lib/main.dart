import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app.dart';
import 'controllers/contact_controller.dart';
import 'controllers/experience_controller.dart';
import 'controllers/project_controller.dart';
import 'controllers/resume_controller.dart';
import 'controllers/theme_controller.dart';
import 'controllers/scroll_controller.dart';

void main() {
  Get.put(ProjectController(), permanent: true);
  Get.put(ThemeController(), permanent: true);
  Get.put(ExperienceController(), permanent: true);
  Get.put(ScrollPageController(), permanent: true);
  Get.put(ResumeController(), permanent: true);
  Get.put(ContactController(), permanent: true);
  runApp(const Portfolio());
}
