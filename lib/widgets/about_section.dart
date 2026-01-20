import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:typethis/typethis.dart';

import '../controllers/resume_controller.dart';
import '../core/responsive.dart';
import '../utils/resume_utils.dart';

class AboutSection extends StatelessWidget {
  AboutSection({super.key});

  final resumeController = Get.find<ResumeController>();

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 32,
      ),
      width: double.infinity,
      child: isMobile ? _mobileLayout(context) : _desktopLayout(context),
    );
  }

  Widget _mobileLayout(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: _content(context),
    );
  }

  Widget _desktopLayout(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: _content(context),
          ),
        ),
        SizedBox(width: 60),
        Expanded(
          child: Container(
            height: 320,
            decoration: BoxDecoration(
              color: theme.cardColor,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(20),
                  blurRadius: 30,
                  offset: const Offset(0, 20),
                ),
              ],
            ),
            alignment: Alignment.center,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.person, size: 80, color: Colors.grey),
                SizedBox(height: 12),
                Text('Profile Photo'),
              ],
            ),
          ),
        ),
      ],
    );
  }

  List<Widget> _content(BuildContext context) {
    final theme = Theme.of(context);

    return [
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: theme.colorScheme.primary.withAlpha(20),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          '👋 Hello, I’m',
          style: TextStyle(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      const SizedBox(height: 16),
      Text(
        'Nidhi Singh',
        style: theme.textTheme.headlineMedium?.copyWith(
          fontWeight: FontWeight.bold,
        ),
      ),

      const SizedBox(height: 8),

      TypeThis(
        string: 'Flutter Developer',
        speed: 150,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w500,
          color: theme.colorScheme.primary,
        ),
        textAlign: TextAlign.center,
      ),
      const SizedBox(height: 20),
      Text(
        'Building high-performance Flutter apps for mobile & web with clean UI, scalable architecture, and delightful user experiences.',
        style: TextStyle(
          height: 1.6,
          fontSize: 15,
          color: theme.textTheme.bodyMedium?.color?.withAlpha(210),
        ),
      ),

      const SizedBox(height: 20),
      Text(
        'Flutter Developer with 1.7+ years of experience building scalable, high-performance mobile and web applications across gaming, fintech, and AI-driven platforms. Currently working as a Software Engineer at QuickTouch Technologies (NSE-listed), contributing to dynamic, data-driven solutions, system optimization, and feature enhancements. Previously at Circle of Games, I played a key role in revamping a 100K+ user gaming application.',
        style: TextStyle(height: 1.7, color: Colors.grey.shade600),
      ),

      const SizedBox(height: 28),
      Wrap(
        spacing: 10,
        runSpacing: 10,
        children:
            [
              'Flutter',
              'Dart',
              'React',
              'JavaScript',
              'Node.js',
              'Web3',
              'MongoDb',
              'SQL',
            ].map((tech) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: theme.cardColor,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Text(
                  tech,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              );
            }).toList(),
      ),

      const SizedBox(height: 36),
      Wrap(
        spacing: 16,
        runSpacing: 12,
        children: [
          ElevatedButton.icon(
            onPressed: resumeController.viewResume,
            icon: const Icon(Icons.visibility),
            label: const Text('View Resume'),
          ),

          Obx(
            () => OutlinedButton.icon(
              onPressed: resumeController.isDownloading.value
                  ? null
                  : resumeController.downloadResume,
              icon: resumeController.isDownloading.value
                  ? SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.download),
              label: Text(
                resumeController.isDownloading.value
                    ? 'Downloading...'
                    : 'Download Resume',
              ),
            ),
          ),
        ],
      ),
    ];
  }
}
