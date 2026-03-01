import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutSection extends StatefulWidget {
  const AboutSection({super.key});

  @override
  State<AboutSection> createState() => _AboutSectionState();

  static TextSpan _link(String text) {
    return TextSpan(
      text: text,
      style: const TextStyle(
        color: Color(0xFF2E8B6D),
        fontWeight: FontWeight.w600,
      ),
      recognizer: TapGestureRecognizer()
        ..onTap = () async {
          final uri = Uri.parse("https://google.com");
          if (await canLaunchUrl(uri)) {
            await launchUrl(uri, mode: LaunchMode.externalApplication);
          }
        },
    );
  }

  static Future<void> openResume() async {
    final uri = Uri.parse("/resume.pdf");
    await launchUrl(uri);
  }
}

class _AboutSectionState extends State<AboutSection> {
  bool isHovering = false;
  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 900;

    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 120 : 24,
        vertical: 90,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          isDesktop ? _desktopLayout(context) : _mobileLayout(context),
        ],
      ),
    );
  }

  Widget _desktopLayout(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _leftBorder(),
        const SizedBox(width: 28),
        Expanded(flex: 3, child: _aboutText(context)),
        const SizedBox(width: 60),
        Expanded(flex: 2, child: _profileSection(context, true)),
      ],
    );
  }

  Widget _mobileLayout(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _profileSection(context, false),
        const SizedBox(height: 40),
        _aboutText(context),
      ],
    );
  }

  Widget _leftBorder() {
    return Container(width: 2, height: 450, color: const Color(0xFF2E8B6D));
  }
  Widget _aboutText(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 900;

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 700),
      child: Column(
        crossAxisAlignment: isDesktop
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        children: [
          Text(
            "About Me",
            textAlign: isDesktop ? TextAlign.left : TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: isDesktop ? 38 : 28,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF2E8B6D),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            "I am a passionate Flutter developer with hands-on experience in building "
            "scalable, clean and high-performance cross-platform applications.\n\n"
            "Currently working on real-world projects involving Firebase, REST APIs, "
            "authentication systems, real-time communication and modern UI/UX practices. "
            "I enjoy solving complex problems and turning ideas into production-ready applications.\n\n"
            "I focus on writing maintainable code, creating smooth user experiences "
            "and continuously improving my development skills. My goal is to build "
            "impactful digital products that are both functional and visually appealing.\n\n"
            "Let’s build something amazing together ",
            textAlign: isDesktop ? TextAlign.left : TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: isDesktop ? 16 : 14,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _profileSection(BuildContext context, bool isDesktop) {
    return Column(
      children: [
        Container(
          width: isDesktop ? 180 : 140,
          height: isDesktop ? 180 : 140,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFF2E8B6D), width: 4),
            image: const DecorationImage(
              image: AssetImage("assets/profile.png"),
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          "Ratnesh Pandey",
          style: GoogleFonts.poppins(
            fontSize: isDesktop ? 30 : 22,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        MouseRegion(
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
            duration: Duration(milliseconds: 200),
            transform: isHovering
                ? (Matrix4.identity()..translate(0, -4))
                : Matrix4.identity(),
            child: ElevatedButton.icon(
              onPressed: AboutSection.openResume,
              icon: const Icon(Icons.download, size: 18, color: Colors.white),
              label: Text(
                "Download Resume",
                style: GoogleFonts.inter(
                  color: Colors.white.withOpacity(1),
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: isHovering
                    ? const Color(0xFF2E8B6D)
                    : const Color(0xFF4CAF8C),
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
