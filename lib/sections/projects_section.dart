import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../core/constants.dart';
import '../widgets/project_card.dart';
import '../core/responsive.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = Responsive.isMobile(context);
    final Color primaryColor = Theme.of(context).primaryColor;
    final Color secondaryColor = Theme.of(context).colorScheme.secondary;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Background Glow Blob 1 (Top Left)
        Positioned(
          top: -40,
          left: -120,
          child: Container(
            width: 320,
            height: 320,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  primaryColor.withOpacity(0.1),
                  primaryColor.withOpacity(0.0),
                ],
              ),
            ),
          ),
        ).animate().fadeIn(duration: 1000.ms),

        // Background Glow Blob 2 (Bottom Right)
        Positioned(
          bottom: -80,
          right: -120,
          child: Container(
            width: 380,
            height: 380,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  secondaryColor.withOpacity(0.08),
                  secondaryColor.withOpacity(0.0),
                ],
              ),
            ),
          ),
        ).animate().fadeIn(duration: 1000.ms),

        // Main Content Container
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    '04. ',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Projects',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Theme.of(context).textTheme.bodyLarge!.color!,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    child: Container(
                      height: 1,
                      color: Theme.of(
                        context,
                      ).textTheme.bodyMedium!.color!.withOpacity(0.15),
                    ),
                  ),
                ],
              ).animate().fadeIn(duration: 600.ms).slideX(begin: -0.2, end: 0),
              const SizedBox(height: 48),

              LayoutBuilder(
                builder: (context, constraints) {
                  final List<Map<String, dynamic>> projects =
                      AppConstants.projects;

                  if (isMobile) {
                    // Vertical Stack layout for Mobile: allow natural dynamic sizes
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: projects.asMap().entries.map((entry) {
                        int idx = entry.key;
                        var project = entry.value;
                        return Padding(
                          padding: EdgeInsets.only(
                            bottom: idx == projects.length - 1 ? 0 : 24,
                          ),
                          child: ProjectCard(project: project)
                              .animate()
                              .fadeIn(
                                delay: Duration(
                                  milliseconds: 200 + (idx * 100),
                                ),
                                duration: 600.ms,
                              )
                              .slideY(begin: 0.2, end: 0),
                        );
                      }).toList(),
                    );
                  } else {
                    // Row Layout with IntrinsicHeight for Desktop/Tablet:
                    // Group projects in chunks of 2, so cards in the same row match heights but size dynamically to content.
                    final List<List<Map<String, dynamic>>> rows = [];
                    for (int i = 0; i < projects.length; i += 2) {
                      final List<Map<String, dynamic>> row = [];
                      row.add(projects[i]);
                      if (i + 1 < projects.length) {
                        row.add(projects[i + 1]);
                      }
                      rows.add(row);
                    }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: rows.asMap().entries.map((rowEntry) {
                        int rowIdx = rowEntry.key;
                        final List<Map<String, dynamic>> rowItems =
                            rowEntry.value;

                        return Padding(
                          padding: EdgeInsets.only(
                            bottom: rowIdx == rows.length - 1 ? 0 : 24,
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: rowItems.asMap().entries.map((itemEntry) {
                              int colIdx = itemEntry.key;
                              final project = itemEntry.value;

                              return Expanded(
                                child: Padding(
                                  padding: EdgeInsets.only(
                                    right: colIdx == rowItems.length - 1
                                        ? 0
                                        : 24,
                                  ),
                                  child: ProjectCard(project: project)
                                      .animate()
                                      .fadeIn(
                                        delay: Duration(
                                          milliseconds:
                                              200 +
                                              ((rowIdx * 2 + colIdx) * 100),
                                        ),
                                        duration: 600.ms,
                                      )
                                      .slideY(begin: 0.2, end: 0),
                                ),
                              );
                            }).toList(),
                          ),
                        );
                      }).toList(),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
