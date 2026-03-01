import 'package:flutter/material.dart';

class ServicesSection extends StatefulWidget {
  const ServicesSection({super.key});

  @override
  State<ServicesSection> createState() => _ServicesSectionState();
}

class _ServicesSectionState extends State<ServicesSection> {
  bool isHovering = false;
  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 900;

    return Container(
      width: double.infinity,
      color: const Color(0xFFB7DFC5),
      padding: EdgeInsets.fromLTRB(
        isDesktop ? 100 : 20,
        120,
        isDesktop ? 100 : 20,
        80,
      ),

      child: Column(
        children: [
          Text(
            "What I Do",
            style: TextStyle(
              fontSize: isDesktop ? 36 : 28,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF2E8B6D),
            ),
          ),
          Container(width: 120, height: 2, color: const Color(0xFF2E8B6D)),
          const SizedBox(height: 60),

          Wrap(
            spacing: 40,
            runSpacing: 40,
            alignment: WrapAlignment.center,
            children: const [
              ServiceCard(
                icon: Icons.code,
                title: "Full App Development",
                description:
                    "I build complete mobile applications using Flutter. "
                    "Currently focused on Android apps, with scalable and "
                    "clean architecture.",
              ),
              ServiceCard(
                icon: Icons.design_services,
                title: "UI/UX Designing",
                description:
                    "I care deeply about UI/UX. I design clean and user-friendly "
                    "interfaces that provide a great user experience.",
              ),
              ServiceCard(
                icon: Icons.flash_on,
                title: "MVP & Functional Prototypes",
                description:
                    "I build working MVPs and functional Flutter applications "
                    "with backend integration, authentication, and real-time features "
                    "to validate ideas quickly.",
              ),
            ],
          ),

          const SizedBox(height: 80),

          Container(
            padding: const EdgeInsets.symmetric(vertical: 40),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20),
              ],
            ),
            child: Wrap(
              alignment: WrapAlignment.spaceEvenly,
              runSpacing: 40,
              children: const [
                // StatItem(number: "28", label: "Open Source Project"),
                // StatItem(number: "11", label: "Technical Post"),
                // StatItem(number: "2", label: "Real World App"),
                // StatItem(number: "1", label: "Year Flutter Experience"),
                StatItem(number: "5+", label: "Flutter Projects"),
                StatItem(number: "1", label: "Internship Experience"),
                StatItem(number: "3", label: "State Management Patterns"),
                StatItem(number: "1", label: "Year Flutter Experience"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ServiceCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String description;

  const ServiceCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  State<ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<ServiceCard> {
  bool isHovering = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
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
            ? (Matrix4.identity()..translate(0, -10))
            : Matrix4.identity(),
        duration: Duration(milliseconds: 200),
        constraints: const BoxConstraints(minHeight: 300),

        width: 300,
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isHovering ? 0.25 : 0.15),
              blurRadius: isHovering ? 30 : 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(widget.icon, size: 48, color: const Color(0xFF2E8B6D)),
            const SizedBox(height: 20),
            Text(
              widget.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2E8B6D),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              widget.description,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                height: 1.6,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class StatItem extends StatelessWidget {
  final String number;
  final String label;

  const StatItem({super.key, required this.number, required this.label});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 200,
      child: Column(
        children: [
          Text(
            number,
            style: const TextStyle(
              fontSize: 42,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2E8B6D),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
