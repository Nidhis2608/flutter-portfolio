import 'package:flutter/material.dart';
import '../core/responsive.dart';
import 'contact_form.dart';
import 'contact_info.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 32,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Contact',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontSize: 32),
          ),
          const SizedBox(height: 12),
          Text(
            'Let’s build something amazing together 🚀',
            style: TextStyle(color: Colors.grey.shade600),
          ),
          const SizedBox(height: 50),

          isMobile
              ? Column(
                  children: const [
                    ContactInfo(),
                    SizedBox(height: 40),
                    ContactForm(),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Expanded(flex: 1, child: ContactInfo()),
                    SizedBox(width: 60),
                    Expanded(flex: 2, child: ContactForm()),
                  ],
                ),
        ],
      ),
    );
  }
}
