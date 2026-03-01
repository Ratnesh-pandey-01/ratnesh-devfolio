import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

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
            "Contact",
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
            runSpacing: 90,
            alignment: WrapAlignment.center,
            children: [
              ContactCard(
                icon: Icons.location_on,
                title: "Location",
                subtitle: "Kanpur, India",
                onTap: () => _openUrl(
                  "https://www.google.com/maps/place/Kanpur,+Uttar+Pradesh,+India",
                ),
              ),
              ContactCard(
                icon: Icons.phone,
                title: "Phone",
                subtitle: "(+91) 9839405673",
                onTap: () => _openUrl("tel:+919839405673"),
              ),
              ContactCard(
                icon: Icons.email,
                title: "Email",
                subtitle: "imratneshpandey@gmail.com",
                onTap: () => _openUrl("mailto:imratneshpandey@gmail.com"),
              ),
              SocialCard(onTap: () {}),
            ],
          ),
        ],
      ),
    );
  }

  static Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}

class ContactCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const ContactCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  State<ContactCard> createState() => _ContactCardState();
}

class _ContactCardState extends State<ContactCard> {
  bool isHovered = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: Duration(milliseconds: 250),
          width: 260,
          height: 220,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(isHovered ? 24 : 12),
            boxShadow: [
              BoxShadow(
                color: isHovered
                    ? const Color(0xFF2E8B6D).withOpacity(0.35)
                    : Colors.black.withOpacity(0.15),
                blurRadius: isHovered ? 35 : 25,
                offset: const Offset(0, 12),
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

class SocialCard extends StatefulWidget {
  final VoidCallback onTap;
  SocialCard({super.key, required this.onTap});

  @override
  State<SocialCard> createState() => _SocialCardState();

  static Future<void> _launch(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}

class _SocialCardState extends State<SocialCard> {
  bool isHovered = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: Duration(milliseconds: 250),
          width: 260,
          height: 220,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(isHovered ? 24 : 12),
            boxShadow: [
              BoxShadow(
                color: isHovered
                    ? const Color(0xFF2E8B6D).withOpacity(0.35)
                    : Colors.black.withOpacity(0.15),
                blurRadius: isHovered ? 35 : 25,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.link, size: 42, color: Color(0xFF2E8B6D)),
              const SizedBox(height: 20),
              const Text(
                "Social Media",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2E8B6D),
                ),
              ),
              const SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  socialIcon(Icons.mail_outline, "https://facebook.com"),
                  socialIcon(
                    LucideIcons.github,
                    "https://github.com/Ratnesh-pandey-01",
                  ),
                  socialIcon(
                    LucideIcons.linkedin500,
                    "https://www.linkedin.com/in/ratnesh-pandey-0332b822a/",
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget socialIcon(IconData icon, String url) {
    return _HoverIcon(icon: icon, url: url);
  }
}

class _HoverIcon extends StatefulWidget {
  final IconData icon;
  final String url;

  const _HoverIcon({required this.icon, required this.url});

  @override
  State<_HoverIcon> createState() => _HoverIconState();
}

class _HoverIconState extends State<_HoverIcon> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: GestureDetector(
        onTap: () => SocialCard._launch(widget.url),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          margin: const EdgeInsets.symmetric(horizontal: 8),
          transform: isHovered
              ? (Matrix4.identity()
                  ..translate(0, -8)
                  ..scale(1.1))
              : Matrix4.identity(),
          child: Icon(
            widget.icon,
            size: 24,
            color: isHovered ? const Color(0xFF2E8B6D) : Colors.black87,
          ),
        ),
      ),
    );
  }
}
