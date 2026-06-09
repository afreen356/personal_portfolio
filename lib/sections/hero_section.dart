import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';
import '../core/constants.dart';
import '../core/theme.dart';
import '../core/responsive.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({Key? key}) : super(key: key);

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      debugPrint('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isDesktop = Responsive.isDesktop(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
      child: isDesktop
          ? Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(child: _buildTextContent(context, true)),
                const SizedBox(width: 48),
                _buildProfileImage(context),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _buildProfileImage(context),
                const SizedBox(height: 48),
                _buildTextContent(context, false),
              ],
            ),
    );
  }

  Widget _buildTextContent(BuildContext context, bool isDesktop) {
    return Column(
      crossAxisAlignment: isDesktop ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Theme.of(context).primaryColor.withOpacity(0.3)),
              ),
              child: Text(
                'Hi, my name is',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Theme.of(context).primaryColor,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
              ),
            ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.5, end: 0),
          ],
        ),
        const SizedBox(height: 24),
        ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: (bounds) => LinearGradient(
            colors: [
              Theme.of(context).textTheme.bodyLarge!.color!,
              Theme.of(context).primaryColor,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ).createShader(bounds),
          child: Text(
            AppConstants.name,
            textAlign: isDesktop ? TextAlign.left : TextAlign.center,
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  fontSize: Responsive.isMobile(context) ? 48 : 72,
                  fontWeight: FontWeight.w900,
                  height: 1.1,
                ),
          ),
        ).animate().fadeIn(delay: 200.ms, duration: 800.ms).slideY(begin: 0.3, end: 0),
        const SizedBox(height: 16),
        Text(
          AppConstants.title,
          textAlign: isDesktop ? TextAlign.left : TextAlign.center,
          style: Theme.of(context).textTheme.displayMedium?.copyWith(
                color: Theme.of(context).textTheme.bodyMedium!.color!.withOpacity(0.7),
                fontSize: Responsive.isMobile(context) ? 32 : 48,
                fontWeight: FontWeight.bold,
              ),
        ).animate().fadeIn(delay: 400.ms, duration: 800.ms).slideY(begin: 0.3, end: 0),
        const SizedBox(height: 32),
        SizedBox(
          width: isDesktop ? 600 : double.infinity,
          child: Text(
            AppConstants.tagline,
            textAlign: isDesktop ? TextAlign.left : TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).textTheme.bodyMedium!.color!.withOpacity(0.8),
                  height: 1.8,
                  fontSize: Responsive.isMobile(context) ? 16 : 20,
                  letterSpacing: 0.5,
                ),
          ),
        ).animate().fadeIn(delay: 600.ms, duration: 800.ms).slideY(begin: 0.3, end: 0),
        const SizedBox(height: 48),
        Wrap(
          spacing: 20,
          runSpacing: 20,
          alignment: isDesktop ? WrapAlignment.start : WrapAlignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Theme.of(context).primaryColor.withOpacity(0.4),
                    blurRadius: 20,
                    spreadRadius: 2,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: ElevatedButton(
                onPressed: () => _launchUrl('mailto:${AppConstants.email}'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  elevation: 0,
                ),
                child: const Text('Get In Touch'),
              ),
            ),
            OutlinedButton.icon(
              onPressed: () => _launchUrl(AppConstants.github),
              icon: const Icon(Icons.code, size: 24),
              label: const Text('GitHub Profile'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Theme.of(context).textTheme.bodyLarge!.color,
                side: BorderSide(color: Theme.of(context).textTheme.bodyMedium!.color!.withOpacity(0.3), width: 2),
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ).animate().fadeIn(delay: 800.ms, duration: 800.ms).slideY(begin: 0.3, end: 0),
      ],
    );
  }

  Widget _buildProfileImage(BuildContext context) {
    return Container(
      width: Responsive.isMobile(context) ? 280 : 380,
      height: Responsive.isMobile(context) ? 280 : 380,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Theme.of(context).primaryColor.withOpacity(0.8), width: 6),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).primaryColor.withOpacity(0.4),
            blurRadius: 60,
            spreadRadius: 10,
          ),
          BoxShadow(
            color: Theme.of(context).primaryColor.withOpacity(0.1),
            blurRadius: 100,
            spreadRadius: 30,
          ),
        ],
        image: const DecorationImage(
          image: AssetImage('asset/profile.jpeg'),
          fit: BoxFit.cover,
          alignment: Alignment(0.0, -0.4),
        ),
      ),
    ).animate().fadeIn(delay: 300.ms, duration: 800.ms).scale(begin: const Offset(0.9, 0.9));
  }
}

