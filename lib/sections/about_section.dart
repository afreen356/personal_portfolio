import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../core/constants.dart';
import '../core/theme.dart';
import '../core/responsive.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                '01. ',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Theme.of(context).primaryColor,
                    ),
              ),
              Text(
                'About Me',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Theme.of(context).textTheme.bodyLarge!.color!,
                    ),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: Container(
                  height: 1,
                  color: Theme.of(context).textTheme.bodyMedium!.color!.withOpacity(0.2),
                ),
              ),
            ],
          ).animate().fadeIn(duration: 600.ms).slideX(begin: -0.2, end: 0),
          const SizedBox(height: 60),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(Responsive.isMobile(context) ? 32 : 48),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface.withOpacity(0.6),
              borderRadius: BorderRadius.circular(32),
              border: Border.all(
                color: Theme.of(context).primaryColor.withOpacity(0.15),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Theme.of(context).primaryColor.withOpacity(0.05),
                  blurRadius: 40,
                  spreadRadius: 10,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  top: -40,
                  left: -20,
                  child: Icon(
                    Icons.format_quote_rounded,
                    size: 160,
                    color: Theme.of(context).primaryColor.withOpacity(0.1),
                  ),
                ),
                Text(
                  AppConstants.profileSummary,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        height: 2.0,
                        color: Theme.of(context).textTheme.bodyLarge!.color!.withOpacity(0.9),
                        fontSize: Responsive.isMobile(context) ? 16 : 20,
                        letterSpacing: 0.5,
                      ),
                ),
              ],
            ),
          ).animate().fadeIn(delay: 200.ms, duration: 800.ms).slideY(begin: 0.2, end: 0),
        ],
      ),
    );
  }
}
