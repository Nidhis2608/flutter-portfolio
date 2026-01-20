import 'package:flutter/material.dart';
import 'package:get/get.dart';

enum SectionType { about, experience, projects, contact }

class ScrollPageController extends GetxController {
  final scrollController = ScrollController();
  final double offset = 80;

  final aboutKey = GlobalKey();
  final experienceKey = GlobalKey();
  final projectKey = GlobalKey();
  final contactKey = GlobalKey();

  final currentSection = SectionType.about.obs;

  @override
  void onInit() {
    super.onInit();
    scrollController.addListener(_onScroll);
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }

  void _onScroll() {
    _updateSection(aboutKey, SectionType.about);
    _updateSection(experienceKey, SectionType.experience);
    _updateSection(projectKey, SectionType.projects);
    _updateSection(contactKey, SectionType.contact);
  }

  void _updateSection(GlobalKey key, SectionType section) {
    final context = key.currentContext;
    if (context == null) return;
    final box = context.findRenderObject() as RenderBox;
    final position = box.localToGlobal(Offset.zero);
    if (position.dy <= 120 && position.dy >= -200) {
      currentSection.value = section;
    }
  }

  void scrollTo(GlobalKey key, SectionType section) {
    currentSection.value = section;
    final context = key.currentContext;
    if (context == null) return;

    Scrollable.ensureVisible(
      context,
      duration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
      alignment: 0.1,
    );
  }
}
