import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../core/constants.dart';
import '../core/theme.dart';
import '../core/responsive.dart';
import '../widgets/skill_chip.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({Key? key}) : super(key: key);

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
                '02. ',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Theme.of(context).primaryColor,
                    ),
              ),
              Text(
                'Technical Skills',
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
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: AppConstants.skills.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: Responsive.isDesktop(context) ? 3 : (Responsive.isTablet(context) ? 2 : 1),
              crossAxisSpacing: 24,
              mainAxisSpacing: 24,
              mainAxisExtent: 280, // Slightly taller to accommodate the premium layout
            ),
            itemBuilder: (context, index) {
              return SkillCard(
                skillGroup: AppConstants.skills[index],
                index: index,
              );
            },
          ),
        ],
      ),
    );
  }
}

class SkillCard extends StatefulWidget {
  final Map<String, dynamic> skillGroup;
  final int index;

  const SkillCard({Key? key, required this.skillGroup, required this.index}) : super(key: key);

  @override
  State<SkillCard> createState() => _SkillCardState();
}

class _SkillCardState extends State<SkillCard> {
  bool _isHovered = false;

  IconData _getIconForCategory(String category) {
    switch (category) {
      case 'Languages': return Icons.code;
      case 'Frameworks & SDKs': return Icons.layers;
      case 'State Management': return Icons.account_tree;
      case 'Architecture': return Icons.architecture;
      case 'Backend & Databases': return Icons.storage;
      case 'API & Networking': return Icons.api;
      case 'Tools': return Icons.build;
      default: return Icons.computer;
    }
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(0, _isHovered ? -8 : 0, 0),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface.withOpacity(_isHovered ? 0.9 : 0.5),
          borderRadius: BorderRadius.circular(24), // Rounder corners
          border: Border.all(
            color: _isHovered 
                ? Theme.of(context).primaryColor.withOpacity(0.5)
                : Theme.of(context).primaryColor.withOpacity(0.1),
            width: _isHovered ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Theme.of(context).primaryColor.withOpacity(_isHovered ? 0.15 : 0.02),
              blurRadius: _isHovered ? 30 : 15,
              spreadRadius: _isHovered ? 5 : 0,
              offset: Offset(0, _isHovered ? 10 : 4),
            ),
          ],
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Background Watermark Icon
            Positioned(
              right: -20,
              bottom: -20,
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 300),
                opacity: _isHovered ? 0.12 : 0.03,
                child: Icon(
                  _getIconForCategory(widget.skillGroup['category']),
                  size: 140,
                  color: Theme.of(context).primaryColor,
                ),
              ),
            ),
            // Content
            Padding(
              padding: const EdgeInsets.all(28.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: _isHovered 
                              ? Theme.of(context).primaryColor
                              : Theme.of(context).primaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(
                          _getIconForCategory(widget.skillGroup['category']),
                          color: _isHovered ? Colors.white : Theme.of(context).primaryColor,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          widget.skillGroup['category'],
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                color: Theme.of(context).textTheme.bodyLarge!.color!,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.5,
                              ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const NeverScrollableScrollPhysics(),
                      child: Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: (widget.skillGroup['items'] as List<String>)
                            .map((skill) => SkillChip(label: skill))
                            .toList(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ).animate().fadeIn(delay: Duration(milliseconds: 200 + (widget.index * 100)), duration: 600.ms).slideY(begin: 0.2, end: 0),
    );
  }
}
