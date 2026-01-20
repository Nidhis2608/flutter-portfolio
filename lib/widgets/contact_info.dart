import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactInfo extends StatelessWidget {
  const ContactInfo({super.key});

  Future<void> _launch(String url) async {
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Get in touch',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Have a project, opportunity, or just want to say hi?\nI’d love to hear from you.',
          style: TextStyle(height: 1.6, color: Colors.grey.shade600),
        ),
        const SizedBox(height: 24),

        _infoRow(Icons.email, 'nidhis2k02@email.com'),
        _infoRow(Icons.location_on, 'India'),
        _infoRow(Icons.phone, '8802748945'),

        const SizedBox(height: 24),

        Row(
          children: [
            _socialImage(
              'assets/images/linkedin.png',
              'Linkedin',
              () => _launch('https://www.linkedin.com/in/nidhii-singh/'),
              context,
            ),
            _socialImage(
              'assets/images/github.png',
              'Github',
              () => _launch('https://github.com/Nidhis2608'),
              context,
            ),
          ],
        ),
      ],
    );
  }

  Widget _infoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.grey),
          const SizedBox(width: 10),
          Text(text),
        ],
      ),
    );
  }

  Widget _socialImage(
    String assetPath,
    String tooltip,
    VoidCallback onTap,
    BuildContext context,
  ) {
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: Tooltip(
        message: tooltip,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary,
          borderRadius: BorderRadius.circular(8),
        ),
        textStyle: TextStyle(color: Colors.white, fontSize: 12),
        waitDuration: Duration(milliseconds: 400),
        showDuration: Duration(seconds: 2),
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: onTap,
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            child: Image.asset(assetPath, width: 24, height: 24),
          ),
        ),
      ),
    );
  }
}
