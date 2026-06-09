import 'package:flutter/material.dart';
import '../core/constants.dart';
import '../core/theme.dart';
import 'package:url_launcher/url_launcher.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({Key? key}) : super(key: key);

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      debugPrint('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'Education & Certifications',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: Theme.of(context).textTheme.bodyLarge!.color!,
                  fontSize: 20,
                ),
          ),
          const SizedBox(height: 16),
          Text(
            '• Mobile App Development using Flutter — Brototype, Calicut (2023 - 2025)\n• Bachelor of Commerce with Computer Application — University of Kannur (2020 - 2023)',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).textTheme.bodyMedium!.color!,
                  height: 1.5,
                ),
          ),
          const SizedBox(height: 48),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: () => _launchUrl(AppConstants.github),
                icon: const Icon(Icons.code),
                color: Theme.of(context).textTheme.bodyMedium!.color!,
                tooltip: 'GitHub',
              ),
              IconButton(
                onPressed: () => _launchUrl(AppConstants.linkedin),
                icon: const Icon(Icons.link), // Using link as placeholder for LinkedIn icon
                color: Theme.of(context).textTheme.bodyMedium!.color!,
                tooltip: 'LinkedIn',
              ),
              IconButton(
                onPressed: () => _launchUrl('mailto:${AppConstants.email}'),
                icon: const Icon(Icons.email),
                color: Theme.of(context).textTheme.bodyMedium!.color!,
                tooltip: 'Email',
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'Designed & Built by ${AppConstants.name}',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).textTheme.bodyMedium!.color!,
                ),
          ),
        ],
      ),
    );
  }
}
