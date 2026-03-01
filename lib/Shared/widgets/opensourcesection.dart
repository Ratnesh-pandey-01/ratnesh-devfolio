import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class OpenSourceSection extends StatefulWidget {
  const OpenSourceSection({super.key});

  @override
  State<OpenSourceSection> createState() => _OpenSourceSectionState();
}

class _OpenSourceSectionState extends State<OpenSourceSection> {
  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 900;

    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 100 : 24,
        vertical: 80,
      ),
      child: Column(
        children: [
          Text(
            "Open Source",
            style: TextStyle(
              fontSize: isDesktop ? 36 : 28,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF2E8B6D),
            ),
          ),

          const SizedBox(height: 12),

          Container(width: 120, height: 2, color: const Color(0xFF2E8B6D)),

          const SizedBox(height: 60),

          Wrap(
            spacing: 40,
            runSpacing: 40,
            alignment: WrapAlignment.center,
            children: const [
              OpenSourceCard(
                icon: Icons.local_parking,
                title: "Parking Alert System",
                subtitle:
                    "Internship project – Developed a real-time vehicle alert application using Flutter with secure audio calling and backend integration. (Company Confidential)",
                url: "",
              ),
              OpenSourceCard(
                icon: Icons.lock_outline,
                title: "Flutter Firebase Auth",
                subtitle:
                    "A complete Flutter authentication app with email login, signup, splash, and logout flows using Firebase",
                url:
                    "https://github.com/Ratnesh-pandey-01/loginx-firebase-auth",
              ),
              OpenSourceCard(
                icon: Icons.person,
                title: "Flutter Profile & Login",
                subtitle:
                    "A Flutter app demonstrating login, session management, splash screen, and persistent user profile using SharedPreferences.",
                url:
                    "https://github.com/Ratnesh-pandey-01/flutter-profile-login",
              ),
              OpenSourceCard(
                icon: Icons.wallpaper,
                title: "Wallpaper App",
                subtitle:
                    "A beautiful Flutter wallpaper app with category browsing, image preview, and download functionality.",
                url: "https://github.com/Ratnesh-pandey-01/Wallpaper-App",
              ),
              OpenSourceCard(
                icon: Icons.plus_one,
                title: "Counter App using GetX",
                subtitle:
                    "Simple counter app built with Flutter using Getx state management.",
                url:
                    "https://github.com/Ratnesh-pandey-01/Counter_app_using_Getx",
              ),
              OpenSourceCard(
                icon: Icons.calculate,
                title: "Counter App using BLoC",
                subtitle:
                    "A simple Flutter counter application demonstrating state management using BLoC pattern.",
                url:
                    "https://github.com/Ratnesh-pandey-01/counter_app_using_with_bloc",
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class OpenSourceCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String url;

  const OpenSourceCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.url,
  });

  @override
  State<OpenSourceCard> createState() => _OpenSourceCardState();

  static Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}

class _OpenSourceCardState extends State<OpenSourceCard> {
  bool isHovering = false;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      //onTap: () => OpenSourceCard._openUrl(widget.url),
      onTap: widget.url.isNotEmpty
          ? () => OpenSourceCard._openUrl(widget.url)
          : null,
      borderRadius: BorderRadius.circular(12),
      child: MouseRegion(
        // cursor: SystemMouseCursors.click,
        cursor: widget.url.isNotEmpty
            ? SystemMouseCursors.click
            : SystemMouseCursors.basic,
        onEnter: (_) {
          setState(() {
            isHovering = true;
          });
        },
        onExit: (_) {
          setState(() {
            isHovering = false;
          });
        },
        child: AnimatedContainer(
          transform: isHovering
              ? (Matrix4.identity()..translate(0, -8))
              : Matrix4.identity(),
          duration: Duration(milliseconds: 200),
          width: 270,
          height: 270,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(isHovering ? 0.25 : 0.15),
                blurRadius: isHovering ? 35 : 25,
                offset: Offset(0, isHovering ? 18 : 12),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(widget.icon, size: 42, color: const Color(0xFF2E8B6D)),
              const SizedBox(height: 20),
              Text(
                widget.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2E8B6D),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                widget.subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 14, color: Colors.black87),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
