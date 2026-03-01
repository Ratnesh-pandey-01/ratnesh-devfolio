import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Maintextsection extends StatefulWidget {
  final VoidCallback onMyWorkClick;
  const Maintextsection({super.key, required this.onMyWorkClick});

  @override
  State<Maintextsection> createState() => _MaintextsectionState();
}

class _MaintextsectionState extends State<Maintextsection> {
  // final List<String> titles = [
  //   "Flutter Developer",
  //   "WebRTC Integration Specialist",
  //   "Firebase & REST API Expert",
  //   "Cross-Platform App Developer",
  // ];
  final List<String> titles = [
    "Flutter Developer",
    "Mobile App Developer",
    "Cross Platform Developer",
    "Frontend App Developer",
    "Flutter & Firebase Developer",
  ];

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

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Welcome to My Portfolio",
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              color: Colors.white.withOpacity(1),
              letterSpacing: 2,
              fontSize: isDesktop ? 25 : 18,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            "$currentText|",
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              color: Colors.white.withOpacity(1),
              fontSize: isDesktop ? 64 : 40,
              fontWeight: FontWeight.w400,
            ),
          ),

          const SizedBox(height: 32),
          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: ElevatedButton(
              onPressed: widget.onMyWorkClick,
              style: ButtonStyle(
                minimumSize: MaterialStateProperty.all(const Size(250, 40)),

                backgroundColor: MaterialStateProperty.resolveWith<Color>((
                  states,
                ) {
                  if (states.contains(MaterialState.hovered)) {
                    return const Color(0xFF3FAF8C);
                  }
                  return const Color(0xFF4CAF8C);
                }),

                side: MaterialStateProperty.resolveWith<BorderSide>((states) {
                  if (states.contains(MaterialState.hovered)) {
                    return const BorderSide(color: Colors.white, width: 2);
                  }
                  return const BorderSide(color: Colors.transparent, width: 2);
                }),

                shape: MaterialStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),

                padding: MaterialStateProperty.all(
                  const EdgeInsets.symmetric(horizontal: 36, vertical: 16),
                ),
              ),
              child: Text(
                "My Work",
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
