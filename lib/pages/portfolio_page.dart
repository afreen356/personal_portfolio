import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:url_launcher/url_launcher.dart';
import '../core/theme.dart';
import '../core/responsive.dart';
import '../sections/hero_section.dart';
import '../sections/about_section.dart';
import '../sections/skills_section.dart';
import '../sections/experience_section.dart';
import '../sections/projects_section.dart';
import '../sections/contact_section.dart';
import '../sections/footer_section.dart';
import '../core/constants.dart';
import '../core/file_helper.dart';
import '../main.dart';

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({Key? key}) : super(key: key);

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final ScrollController _scrollController = ScrollController();
  
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _skillsKey = GlobalKey();
  final GlobalKey _experienceKey = GlobalKey();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  void _scrollToSection(GlobalKey key) {
    if (key.currentContext != null) {
      Scrollable.ensureVisible(
        key.currentContext!,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOut,
      );
    }
  }

  void _toggleTheme() {
    bool isCurrentlyDark = themeNotifier.value == ThemeMode.dark;
    if (isCurrentlyDark) {
      themeNotifier.value = ThemeMode.light;
    } else {
      themeNotifier.value = ThemeMode.dark;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Responsive.isMobile(context)
          ? AppBar(
              title: Text(
                'Afreen.',
                style: TextStyle(
                  color: Theme.of(context).primaryColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
              actions: [
                ValueListenableBuilder<ThemeMode>(
                  valueListenable: themeNotifier,
                  builder: (_, mode, __) {
                    return IconButton(
                      icon: Icon(mode == ThemeMode.dark ? Icons.light_mode : Icons.dark_mode, color: Theme.of(context).primaryColor),
                      onPressed: _toggleTheme,
                    );
                  },
                ),
                Builder(
                  builder: (context) => IconButton(
                    icon: Icon(Icons.menu, color: Theme.of(context).primaryColor),
                    onPressed: () => Scaffold.of(context).openEndDrawer(),
                  ),
                ),
              ],
            )
          : null,
      endDrawer: Responsive.isMobile(context) ? _buildDrawer() : null,
      body: Stack(
        children: [
          Scrollbar(
            controller: _scrollController,
            thumbVisibility: true,
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Center(
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 1200),
                  child: Column(
                    children: [
                      if (Responsive.isDesktop(context) || Responsive.isTablet(context))
                        const SizedBox(height: 100), // Add padding to clear the floating navbar
                      const HeroSection(),
                      AboutSection(key: _aboutKey),
                      SkillsSection(key: _skillsKey),
                      ExperienceSection(key: _experienceKey),
                      ProjectsSection(key: _projectsKey),
                      ContactSection(key: _contactKey),
                      const FooterSection(),
                    ],
                  ),
                ),
              ),
            ),
          ),
          if (Responsive.isDesktop(context) || Responsive.isTablet(context))
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: _buildDesktopNavBar(),
            ),
        ],
      ),
    );
  }

  Widget _buildDesktopNavBar() {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface.withOpacity(0.8),
        border: Border(
          bottom: BorderSide(
            color: Theme.of(context).primaryColor.withOpacity(0.15),
            width: 1,
          ),
        ),
      ),
      child: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 1200),
              padding: EdgeInsets.symmetric(
                horizontal: Responsive.isTablet(context) ? 24 : 40,
                vertical: 16,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Afreen.',
                    style: TextStyle(
                      color: Theme.of(context).primaryColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                    ),
                  ),
                  Row(
                    children: [
                      _navButton('About', _aboutKey),
                      _navButton('Skills', _skillsKey),
                      _navButton('Experience', _experienceKey),
                      _navButton('Projects', _projectsKey),
                      _navButton('Contact', _contactKey),
                      const SizedBox(width: 16),
                      ValueListenableBuilder<ThemeMode>(
                        valueListenable: themeNotifier,
                        builder: (_, mode, __) {
                          return IconButton(
                            icon: Icon(mode == ThemeMode.dark ? Icons.light_mode : Icons.dark_mode, color: Theme.of(context).primaryColor),
                            onPressed: _toggleTheme,
                          );
                        },
                      ),
                      const SizedBox(width: 16),
                      _buildResumeButton(),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _navButton(String title, GlobalKey key) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: Responsive.isTablet(context) ? 8 : 16),
      child: TextButton(
        onPressed: () => _scrollToSection(key),
        child: Text(
          title,
          style: TextStyle(
            color: Theme.of(context).textTheme.bodyLarge!.color!,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.surface,
      child: ListView(
        padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 24),
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: IconButton(
              icon: Icon(Icons.close, color: Theme.of(context).primaryColor, size: 32),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          const SizedBox(height: 48),
          _drawerItem('About', _aboutKey),
          _drawerItem('Skills', _skillsKey),
          _drawerItem('Experience', _experienceKey),
          _drawerItem('Projects', _projectsKey),
          _drawerItem('Contact', _contactKey),
          const SizedBox(height: 48),
          Center(child: _buildResumeButton()),
        ],
      ),
    );
  }

  Widget _drawerItem(String title, GlobalKey key) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: InkWell(
        onTap: () {
          Navigator.pop(context);
          _scrollToSection(key);
        },
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              color: Theme.of(context).textTheme.bodyLarge!.color!,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResumeButton() {
    return Theme(
      data: Theme.of(context).copyWith(
        cardColor: Theme.of(context).colorScheme.surface.withOpacity(0.95),
      ),
      child: PopupMenuButton<String>(
        offset: const Offset(0, 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: Theme.of(context).primaryColor.withOpacity(0.2),
            width: 1.5,
          ),
        ),
        onSelected: (value) async {
          final String pdfUrl = 'AYSHATH_JABEENA_AFREEN_Resume.pdf';
          if (value == 'view') {
            final Uri uri = Uri.parse(pdfUrl);
            if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
              debugPrint('Could not launch $pdfUrl');
            }
          } else if (value == 'download') {
            downloadFile(pdfUrl, 'Ayshath_Jabeena_Afreen_Resume.pdf');
          }
        },
        itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
          PopupMenuItem<String>(
            value: 'view',
            child: Row(
              children: [
                Icon(Icons.visibility_outlined, color: Theme.of(context).primaryColor, size: 20),
                const SizedBox(width: 12),
                Text(
                  'View Resume',
                  style: TextStyle(
                    color: Theme.of(context).textTheme.bodyLarge!.color,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const PopupMenuDivider(),
          PopupMenuItem<String>(
            value: 'download',
            child: Row(
              children: [
                Icon(Icons.download_outlined, color: Theme.of(context).primaryColor, size: 20),
                const SizedBox(width: 12),
                Text(
                  'Download PDF',
                  style: TextStyle(
                    color: Theme.of(context).textTheme.bodyLarge!.color,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            border: Border.all(
              color: Theme.of(context).primaryColor,
              width: 2,
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Resume',
                style: TextStyle(
                  color: Theme.of(context).primaryColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.keyboard_arrow_down_rounded,
                color: Theme.of(context).primaryColor,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
