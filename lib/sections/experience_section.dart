import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../core/constants.dart';
import '../core/theme.dart';
import '../widgets/experience_tile.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({Key? key}) : super(key: key);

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
                '03. ',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Theme.of(context).primaryColor,
                    ),
              ),
              Text(
                'Experience',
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
          const SizedBox(height: 40),
          ...AppConstants.experience.asMap().entries.map((entry) {
            int idx = entry.key;
            var exp = entry.value;
            return ExperienceTile(
              experience: exp,
              isFirst: idx == 0,
              isLast: idx == AppConstants.experience.length - 1,
            ).animate().fadeIn(delay: (200 + idx * 100).ms, duration: 600.ms).slideY(begin: 0.2, end: 0);
          }).toList(),
        ],
      ),
    );
  }
}
