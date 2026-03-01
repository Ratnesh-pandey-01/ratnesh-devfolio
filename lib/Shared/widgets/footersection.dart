import 'package:flutter/material.dart';

class Footersection extends StatefulWidget {
  const Footersection({super.key});

  @override
  State<Footersection> createState() => _FootersectionState();
}

class _FootersectionState extends State<Footersection> {
  @override
  Widget build(BuildContext context) {
    final year = DateTime.now().year;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 20),
      color: Colors.black87,
      child: Center(
        child: Text(
          "© $year Ratnesh Pandey. All rights reserved.",
          style: const TextStyle(
            fontSize: 14,
            color: Colors.white70,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
}
