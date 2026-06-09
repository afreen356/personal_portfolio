import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../core/theme.dart';
import '../core/responsive.dart';

class ExperienceTile extends StatefulWidget {
  final Map<String, String> experience;
  final bool isFirst;
  final bool isLast;

  const ExperienceTile({
    Key? key, 
    required this.experience,
    this.isFirst = false,
    this.isLast = false,
  }) : super(key: key);

  @override
  State<ExperienceTile> createState() => _ExperienceTileState();
}

class _ExperienceTileState extends State<ExperienceTile> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final bool isDesktop = Responsive.isDesktop(context) || Responsive.isTablet(context);

    if (!isDesktop) {
      return MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          margin: const EdgeInsets.only(bottom: 24),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface.withOpacity(_isHovered ? 0.7 : 0.4),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: _isHovered 
                  ? Theme.of(context).primaryColor.withOpacity(0.4) 
                  : Theme.of(context).primaryColor.withOpacity(0.05),
              width: _isHovered ? 2 : 1,
            ),
          ),
          child: _buildCardContent(isDesktop),
        ),
      );
    }

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: Stack(
        children: [
          // Connecting vertical line (positioned behind the row)
          if (!widget.isLast)
            Positioned(
              left: 39, // centered in the 80px wide logo area
              top: 60,  // start from bottom of logo
              bottom: 0, // go all the way to the bottom of the entire card (including spacing)
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: 2,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      _isHovered
                          ? Theme.of(context).primaryColor
                          : Theme.of(context).primaryColor.withOpacity(widget.isFirst ? 0.6 : 0.25),
                      Theme.of(context).primaryColor.withOpacity(widget.isFirst ? 0.25 : 0.15),
                    ],
                  ),
                ),
              ),
            ),
          // Main layout Row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left Logo Column
              SizedBox(
                width: 80,
                child: Column(
                  children: [
                    () {
                      final Widget logoCircle = AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: widget.experience.containsKey('logo') 
                              ? Colors.white 
                              : Theme.of(context).colorScheme.surface,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: _isHovered 
                                ? Theme.of(context).primaryColor 
                                : Theme.of(context).primaryColor.withOpacity(0.2),
                            width: _isHovered ? 3 : 2,
                          ),
                          boxShadow: [
                            if (widget.isFirst || _isHovered)
                              BoxShadow(
                                color: Theme.of(context).primaryColor.withOpacity(_isHovered ? 0.4 : 0.25),
                                blurRadius: _isHovered ? 16 : 8,
                                spreadRadius: _isHovered ? 2 : 1,
                              ),
                          ],
                          image: widget.experience.containsKey('logo')
                              ? DecorationImage(
                                  image: AssetImage(widget.experience['logo']!),
                                  fit: BoxFit.cover,
                                )
                              : null,
                        ),
                        child: !widget.experience.containsKey('logo')
                            ? Icon(
                                Icons.work_outline_rounded,
                                color: Theme.of(context).primaryColor,
                                size: 28,
                              )
                            : null,
                      );

                      if (widget.isFirst) {
                        return logoCircle
                            .animate(onPlay: (controller) => controller.repeat(reverse: true))
                            .scale(
                              begin: const Offset(1.0, 1.0),
                              end: const Offset(1.06, 1.06),
                              duration: 1500.ms,
                              curve: Curves.easeInOut,
                            )
                            .shimmer(
                              delay: 2000.ms,
                              duration: 1500.ms,
                              color: Theme.of(context).primaryColor.withOpacity(0.25),
                            );
                      }
                      return logoCircle;
                    }(),
                  ],
                ),
              ),
              const SizedBox(width: 24),
              // Right Card Content
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 32),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeOutCubic,
                    padding: const EdgeInsets.all(40),
                    transform: Matrix4.translationValues(_isHovered ? 12 : 0, 0, 0),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface.withOpacity(_isHovered ? 0.7 : 0.4),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: _isHovered 
                            ? Theme.of(context).primaryColor.withOpacity(0.4) 
                            : Theme.of(context).primaryColor.withOpacity(0.05),
                        width: _isHovered ? 2 : 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Theme.of(context).primaryColor.withOpacity(_isHovered ? 0.08 : 0.0),
                          blurRadius: 30,
                          spreadRadius: 5,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: _buildCardContent(isDesktop),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCardContent(bool isDesktop) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.experience['role']!,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: Theme.of(context).textTheme.bodyLarge!.color!,
                          fontSize: isDesktop ? 24 : 20,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.experience['company']!,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Theme.of(context).primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ],
              ),
            ),
            if (isDesktop)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  widget.experience['duration']!,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),
          ],
        ),
        if (!isDesktop) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              widget.experience['duration']!,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).primaryColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
            ),
          ),
        ],
        const SizedBox(height: 24),
        Text(
          widget.experience['description']!,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                height: 1.8,
                color: Theme.of(context).textTheme.bodyMedium!.color!.withOpacity(0.8),
                fontSize: isDesktop ? 16 : 14,
              ),
        ),
        if (widget.experience.containsKey('certificateLink')) ...[
          const SizedBox(height: 24),
          OutlinedButton.icon(
            onPressed: () async {
              final Uri url = Uri.parse(widget.experience['certificateLink']!);
              if (!await launchUrl(url)) {
                debugPrint('Could not launch $url');
              }
            },
            icon: const Icon(Icons.verified_rounded, size: 20),
            label: const Text('View Certificate'),
            style: OutlinedButton.styleFrom(
              foregroundColor: Theme.of(context).primaryColor,
              side: BorderSide(color: Theme.of(context).primaryColor.withOpacity(0.5), width: 1.5),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              textStyle: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 0.5),
            ),
          ),
        ],
      ],
    );
  }
}
