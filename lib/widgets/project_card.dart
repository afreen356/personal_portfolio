import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ProjectCard extends StatefulWidget {
  final Map<String, dynamic> project;

  const ProjectCard({super.key, required this.project});

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _isHovered = false;
  bool _isExpanded = false;

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      debugPrint('Could not launch $url');
    }
  }

  IconData _getIconForProject(String title) {
    final String t = title.toLowerCase();
    if (t.contains('healthcare') || t.contains('health')) {
      return Icons.health_and_safety_outlined;
    } else if (t.contains('bylukz') || t.contains('e-commerce') || t.contains('shopping')) {
      return Icons.shopping_bag_outlined;
    } else if (t.contains('livilon') || t.contains('sofa') || t.contains('furniture')) {
      return Icons.chair_outlined;
    } else if (t.contains('quiz') || t.contains('world')) {
      return Icons.emoji_events_outlined;
    }
    return Icons.folder_open_outlined;
  }

  @override
  Widget build(BuildContext context) {
    // Parse description bullet points
    final String descriptionStr = widget.project['description'] ?? '';
    final List<String> bulletPoints = descriptionStr
        .split('\n')
        .map((e) => e.replaceAll('•', '').trim())
        .where((e) => e.isNotEmpty)
        .toList();

    // Parse tech stack
    final String techStackStr = widget.project['techStack'] ?? '';
    final List<String> tags = techStackStr
        .split('·')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    final String category = widget.project['category'] ?? 'PROJECT';

    final Color primaryColor = Theme.of(context).primaryColor;
    final Color secondaryColor = Theme.of(context).colorScheme.secondary;

    // Define the description column widget using Text.rich to ensure exact intrinsic height calculations
    final Widget descriptionColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: (bulletPoints.length > 3 && !_isExpanded
              ? bulletPoints.take(3)
              : bulletPoints)
          .map((point) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12.0),
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: '›   ',
                  style: TextStyle(
                    color: primaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                TextSpan(
                  text: point,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        height: 1.5,
                        fontSize: 14,
                        color: Theme.of(context).textTheme.bodyMedium!.color!.withOpacity(0.85),
                      ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(0, _isHovered ? -8 : 0, 0),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface.withOpacity(_isHovered ? 0.75 : 0.4),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: _isHovered 
                ? primaryColor.withOpacity(0.5) 
                : primaryColor.withOpacity(0.1),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: primaryColor.withOpacity(_isHovered ? 0.15 : 0.02),
              blurRadius: _isHovered ? 32 : 16,
              spreadRadius: _isHovered ? 2 : 0,
              offset: Offset(0, _isHovered ? 12 : 6),
            ),
            BoxShadow(
              color: secondaryColor.withOpacity(_isHovered ? 0.08 : 0.0),
              blurRadius: 40,
              spreadRadius: _isHovered ? 2 : 0,
              offset: Offset(0, _isHovered ? 12 : 6),
            ),
          ],
        ),
        padding: const EdgeInsets.all(28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Top Row: Category-specific Outline Icon and Links
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: _isHovered 
                        ? primaryColor.withOpacity(0.15)
                        : primaryColor.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    _getIconForProject(widget.project['title']!),
                    size: 28,
                    color: primaryColor,
                  ),
                ),
                Row(
                  children: [
                    if (widget.project['githubLink'] != '#' && widget.project['githubLink'] != '')
                      _buildIconButton(
                        icon: Icons.code_rounded,
                        tooltip: 'GitHub Repository',
                        onPressed: () => _launchUrl(widget.project['githubLink']!),
                      ),
                    if (widget.project['liveLink'] != '#' && widget.project['liveLink'] != '')
                      _buildIconButton(
                        icon: Icons.open_in_new_rounded,
                        tooltip: 'Live Demo',
                        onPressed: () => _launchUrl(widget.project['liveLink']!),
                      ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),
            
            // Category Label
            Text(
              category,
              style: TextStyle(
                color: primaryColor,
                fontSize: 11,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 8),

            // Project Title
            Text(
              widget.project['title']!,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: Theme.of(context).textTheme.bodyLarge!.color!,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
            ),
            const SizedBox(height: 16),
            
            // Description Bullet Points (natural sizing, no Expanded/Spacer constraints)
            descriptionColumn,
            
            // Show More / Show Less Button
            if (bulletPoints.length > 3)
              Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _isExpanded = !_isExpanded;
                      });
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _isExpanded ? 'Show Less' : 'Show More',
                          style: TextStyle(
                            color: primaryColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Icon(
                          _isExpanded 
                              ? Icons.keyboard_arrow_up_rounded 
                              : Icons.keyboard_arrow_down_rounded,
                          color: primaryColor,
                          size: 18,
                        ),
                      ],
                    ),
                  ),
                ),
              ),

            const SizedBox(height: 16),
            
            // Tech Stack Wrap
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: tags.map((tag) {
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: primaryColor.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: primaryColor.withOpacity(0.15),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    tag,
                    style: TextStyle(
                      color: primaryColor.withOpacity(0.85),
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'monospace',
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIconButton({
    required IconData icon,
    required String tooltip,
    required VoidCallback onPressed,
  }) {
    return Tooltip(
      message: tooltip,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(
              icon,
              size: 20,
              color: Theme.of(context).textTheme.bodyLarge!.color!.withOpacity(0.7),
            ),
          ),
        ),
      ),
    );
  }
}
