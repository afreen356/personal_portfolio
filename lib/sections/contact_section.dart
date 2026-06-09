import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';
import '../core/constants.dart';
import '../core/responsive.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();
  bool _isSending = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _sendMessageDirectly() async {
    final String name = _nameController.text.trim();
    final String email = _emailController.text.trim();
    final String message = _messageController.text.trim();

    if (name.isEmpty || email.isEmpty || message.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields.')),
      );
      return;
    }

    final RegExp emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(email)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid email address.')),
      );
      return;
    }

    setState(() {
      _isSending = true;
    });

    try {
      final response = await http.post(
        Uri.parse('https://formsubmit.co/ajax/${AppConstants.email}'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'name': name,
          'email': email,
          'message': message,
          '_subject': 'New Message from Portfolio Website',
          '_captcha': 'false',
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        final bool isSuccess = responseData['success'] == 'true' || responseData['success'] == true;

        if (isSuccess) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Message sent successfully! Check your inbox to activate FormSubmit if this is your first submission.'),
                backgroundColor: Colors.green,
                duration: Duration(seconds: 8),
              ),
            );
            _nameController.clear();
            _emailController.clear();
            _messageController.clear();
          }
        } else {
          throw Exception(responseData['message'] ?? 'FormSubmit error.');
        }
      } else {
        throw Exception('Server returned status code ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('Error sending message: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to send message: ${e.toString().replaceAll('Exception: ', '')}'),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSending = false;
        });
      }
    }
  }

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $url');
    }
  }

  Future<void> _copyEmailToClipboard() async {
    await Clipboard.setData(const ClipboardData(text: AppConstants.email));
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Email copied to clipboard!')),
      );
    }
  }

  Widget _buildLinkedInIcon() {
    return Container(
      width: 24,
      height: 24,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: const Color(0xFF0077B5),
        borderRadius: BorderRadius.circular(6),
      ),
      child: const Text(
        'in',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 13,
          fontFamily: 'sans-serif',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isMobile = Responsive.isMobile(context);
    final Color primaryColor = Theme.of(context).primaryColor;
    final Color secondaryColor = Theme.of(context).colorScheme.secondary;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Background Glow Blob 1
        Positioned(
          top: -20,
          right: -100,
          child: Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  primaryColor.withOpacity(0.08),
                  primaryColor.withOpacity(0.0),
                ],
              ),
            ),
          ),
        ).animate().fadeIn(duration: 1000.ms),

        // Main Layout Container
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Section Header
              Row(
                children: [
                  Text(
                    '05. ',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  Text(
                    'Connect with Me',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: Theme.of(context).textTheme.bodyLarge!.color!,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    child: Container(
                      height: 1,
                      color: Theme.of(context).textTheme.bodyMedium!.color!.withOpacity(0.15),
                    ),
                  ),
                ],
              ).animate().fadeIn(duration: 600.ms).slideX(begin: -0.2, end: 0),
              const SizedBox(height: 48),

              // Split Layout
              isMobile
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _buildMessageForm(primaryColor, secondaryColor),
                        const SizedBox(height: 40),
                        _buildSocialColumn(primaryColor, true),
                      ],
                    )
                  : IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            flex: 12,
                            child: _buildMessageForm(primaryColor, secondaryColor),
                          ),
                          const SizedBox(width: 48),
                          Expanded(
                            flex: 10,
                            child: _buildSocialColumn(primaryColor, false),
                          ),
                        ],
                      ),
                    ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMessageForm(Color primaryColor, Color secondaryColor) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface.withOpacity(0.25),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: primaryColor.withOpacity(0.08),
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ContactTextField(
            controller: _nameController,
            hintText: 'Your Name',
            icon: Icons.person_outline_rounded,
            enabled: !_isSending,
          ),
          const SizedBox(height: 20),
          ContactTextField(
            controller: _emailController,
            hintText: 'Your Email',
            icon: Icons.email_outlined,
            enabled: !_isSending,
          ),
          const SizedBox(height: 20),
          ContactTextField(
            controller: _messageController,
            hintText: 'Your Message',
            icon: Icons.chat_bubble_outline_rounded,
            maxLines: 5,
            enabled: !_isSending,
          ),
          const SizedBox(height: 28),
          Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: primaryColor.withOpacity(0.3),
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ElevatedButton.icon(
              onPressed: _isSending ? null : _sendMessageDirectly,
              icon: _isSending
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : const Icon(Icons.send_rounded, size: 20),
              label: Text(_isSending ? 'Sending...' : 'Send Message'),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
                disabledBackgroundColor: primaryColor.withOpacity(0.6),
                disabledForegroundColor: Colors.white.withOpacity(0.8),
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                elevation: 0,
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.1, end: 0);
  }

  Widget _buildSocialColumn(Color primaryColor, bool isMobile) {
    final List<Widget> cards = [
      SocialCard(
        iconWidget: Icon(Icons.email_outlined, color: primaryColor, size: 24),
        title: 'Email',
        subtitle: AppConstants.email,
        onTap: () => _launchUrl('mailto:${AppConstants.email}'),
        trailing: Tooltip(
          message: 'Copy Email',
          child: IconButton(
            onPressed: _copyEmailToClipboard,
            icon: Icon(Icons.copy_rounded, color: primaryColor.withOpacity(0.8), size: 20),
          ),
        ),
      ),
      SocialCard(
        iconWidget: _buildLinkedInIcon(),
        title: 'LinkedIn',
        subtitle: 'ayshath-jabeena-afreen-k-h-62bb792b4',
        onTap: () => _launchUrl(AppConstants.linkedin),
      ),
      SocialCard(
        iconWidget: Icon(Icons.code_rounded, color: primaryColor, size: 24),
        title: 'GitHub',
        subtitle: 'afreen356',
        onTap: () => _launchUrl(AppConstants.github),
      ),
      SocialCard(
        iconWidget: Icon(Icons.terminal_rounded, color: primaryColor, size: 24),
        title: 'LeetCode',
        subtitle: 'afree356',
        onTap: () => _launchUrl(AppConstants.leetcode),
      ),
    ];

    if (isMobile) {
      return Column(
        children: cards.expand((card) => [card, const SizedBox(height: 20)]).toList()..removeLast(),
      );
    } else {
      return Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: cards,
      );
    }
  }
}

// Modern Custom Stateful Contact Text Field
class ContactTextField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final IconData icon;
  final int maxLines;
  final bool enabled;

  const ContactTextField({
    Key? key,
    required this.controller,
    required this.hintText,
    required this.icon,
    this.maxLines = 1,
    required this.enabled,
  }) : super(key: key);

  @override
  State<ContactTextField> createState() => _ContactTextFieldState();
}

class _ContactTextFieldState extends State<ContactTextField> {
  bool _isFocused = false;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(() {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = Theme.of(context).primaryColor;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface.withOpacity(
              widget.enabled 
                  ? (_isFocused ? 0.65 : 0.35)
                  : 0.15,
            ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: _isFocused 
              ? primaryColor.withOpacity(0.6)
              : primaryColor.withOpacity(0.12),
          width: 1.5,
        ),
        boxShadow: _isFocused
            ? [
                BoxShadow(
                  color: primaryColor.withOpacity(0.08),
                  blurRadius: 15,
                  spreadRadius: 1,
                )
              ]
            : [],
      ),
      child: Row(
        crossAxisAlignment: widget.maxLines > 1 
            ? CrossAxisAlignment.start 
            : CrossAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsets.only(
              left: 18, 
              top: widget.maxLines > 1 ? 18 : 0,
            ),
            child: Icon(
              widget.icon, 
              color: _isFocused 
                  ? primaryColor 
                  : primaryColor.withOpacity(0.5), 
              size: 22,
            ),
          ),
          Expanded(
            child: TextField(
              controller: widget.controller,
              focusNode: _focusNode,
              enabled: widget.enabled,
              maxLines: widget.maxLines,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 16),
              decoration: InputDecoration(
                hintText: widget.hintText,
                hintStyle: TextStyle(
                  color: Theme.of(context).textTheme.bodyMedium!.color!.withOpacity(0.4),
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Modern Custom Stateful Social Card
class SocialCard extends StatefulWidget {
  final Widget iconWidget;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final Widget? trailing;

  const SocialCard({
    Key? key,
    required this.iconWidget,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.trailing,
  }) : super(key: key);

  @override
  State<SocialCard> createState() => _SocialCardState();
}

class _SocialCardState extends State<SocialCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = Theme.of(context).primaryColor;
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          transform: Matrix4.translationValues(0, _isHovered ? -5 : 0, 0),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface.withOpacity(_isHovered ? 0.75 : 0.4),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: _isHovered 
                  ? primaryColor.withOpacity(0.5)
                  : primaryColor.withOpacity(0.12),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: primaryColor.withOpacity(_isHovered ? 0.12 : 0.02),
                blurRadius: _isHovered ? 25 : 10,
                spreadRadius: _isHovered ? 2 : 0,
                offset: Offset(0, _isHovered ? 8 : 4),
              ),
            ],
          ),
          child: Row(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: _isHovered 
                      ? primaryColor.withOpacity(0.15)
                      : primaryColor.withOpacity(0.06),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: widget.iconWidget,
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      widget.title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Theme.of(context).textTheme.bodyLarge!.color!,
                          ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      widget.subtitle,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).textTheme.bodyMedium!.color!.withOpacity(0.6),
                            fontSize: 14,
                            letterSpacing: 0.2,
                          ),
                    ),
                  ],
                ),
              ),
              if (widget.trailing != null) widget.trailing!,
            ],
          ),
        ),
      ),
    );
  }
}
