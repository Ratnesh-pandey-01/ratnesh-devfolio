import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class Herosection extends StatefulWidget {
  const Herosection({super.key});

  @override
  State<Herosection> createState() => _HerosectionState();
}

class _HerosectionState extends State<Herosection> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: BoxConstraints(
        minHeight: MediaQuery.of(context).size.height * 0.85,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            Color(0xFF1E293B), // dark blue
            Color(0xFF3BAA83), // green
          ],
        ),
      ),
      child: Stack(
        children: [
          // Bottom wave
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: ClipPath(
              clipper: BottomWaveClipper(),
              child: Container(height: 120, color: Colors.white),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isDesktop = constraints.maxWidth > 900;
                return isDesktop ? desktopHero() : mobileHero();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget desktopHero() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: const [
        Expanded(flex: 4, child: HeroImage()),
        Expanded(flex: 6, child: HeroText()),
      ],
    );
  }

  Widget mobileHero() {
    return const Column(
      children: [HeroImage(), SizedBox(height: 32), HeroText(center: true)],
    );
  }
}

class HeroImage extends StatelessWidget {
  const HeroImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withOpacity(0.25),
        ),
        child: const CircleAvatar(
          radius: 90,
          backgroundImage: AssetImage("assets/images/profile.jpg"),
        ),
      ),
    );
  }
}

class HeroText extends StatelessWidget {
  final bool center;
  const HeroText({super.key, this.center = false});

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 900;

    return Column(
      crossAxisAlignment: center
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        Text(
          "Ratnesh",
          style: TextStyle(
            fontSize: isDesktop ? 56 : 42,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(
          "Pandey",
          style: TextStyle(
            fontSize: isDesktop ? 56 : 42,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 12),
        const HeroTypingText(),
        const SizedBox(height: 24),

        ElevatedButton.icon(
          onPressed: () async {
            final uri = Uri.parse("resume.pdf");
            await launchUrl(uri, mode: LaunchMode.externalApplication);
          },
          icon: const Icon(Icons.download, color: Colors.white),
          label: const Text(
            "Download Resume",
            style: TextStyle(color: Colors.white),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2E8B6D),
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
          ),
        ),
      ],
    );
  }
}

class HeroTypingText extends StatefulWidget {
  const HeroTypingText({super.key});

  @override
  State<HeroTypingText> createState() => _HeroTypingTextState();
}

class _HeroTypingTextState extends State<HeroTypingText> {
  final List<String> titles = ["Flutter Developer", "Content Writer", "Boxer"];

  int titleIndex = 0;
  int charIndex = 0;
  String currentText = "";

  @override
  void initState() {
    super.initState();
    _startTyping();
  }

  void _startTyping() async {
    while (mounted) {
      await Future.delayed(const Duration(milliseconds: 70));

      if (charIndex < titles[titleIndex].length) {
        setState(() {
          currentText += titles[titleIndex][charIndex];
          charIndex++;
        });
      } else {
        await Future.delayed(const Duration(seconds: 1));
        setState(() {
          charIndex = 0;
          currentText = "";
          titleIndex = (titleIndex + 1) % titles.length;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 900;

    return Text(
      "$currentText|",
      style: TextStyle(
        color: Colors.white70,
        fontSize: isDesktop ? 28 : 20,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}

class BottomWaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 40);

    path.quadraticBezierTo(
      size.width / 2,
      size.height,
      size.width,
      size.height - 40,
    );

    path.lineTo(size.width, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
