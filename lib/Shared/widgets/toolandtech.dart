import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class Toolandtech extends StatefulWidget {
  const Toolandtech({super.key});

  @override
  State<Toolandtech> createState() => _ToolandtechState();
}

class _ToolandtechState extends State<Toolandtech> {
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
            "Tool & Tech",
            style: TextStyle(
              fontSize: isDesktop ? 36 : 28,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF2E8B6D),
            ),
          ),
          SizedBox(height: 12),
          Container(width: 120, height: 2, color: const Color(0xFF2E8B6D)),
          SizedBox(height: 60),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 60,
            runSpacing: 50,
            children: [
              ToolItem(assets: "assets/flutterlogo.png", name: "flutter"),
              ToolItem(assets: "assets/dart.png", name: "Dart"),
              ToolItem(
                assets: "assets/firebase.svg",
                name: "Firebase",
                isSvg: true,
              ),
              ToolItem(
                assets: "assets/Visual_Studio_Code_1.35_icon.svg",
                name: "VS Code",
                isSvg: true,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ToolItem extends StatelessWidget {
  final String name;
  final String assets;
  final bool isSvg;

  const ToolItem({
    super.key,
    required this.assets,
    required this.name,
    this.isSvg = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 100,
      child: Column(
        children: [
          isSvg
              ? SvgPicture.asset(assets, height: 48)
              : Image.asset(assets, height: 48, fit: BoxFit.contain),
          const SizedBox(height: 12),
          Text(
            name,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.black87),
          ),
        ],
      ),
    );
  }
}
