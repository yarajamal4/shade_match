import 'package:flutter/material.dart';

import '../core/constants.dart';

class Heading extends StatelessWidget {
  final String title, sub;
  const Heading(this.title, this.sub, {super.key});
  @override
  Widget build(BuildContext context) => Column(
    children: [
      Text(
        title,
        style: const TextStyle(
          fontFamily: 'serif',
          fontSize: 30,
          fontWeight: FontWeight.w700,
          color: plum,
        ),
      ),
      const SizedBox(height: 8),
      Text(
        sub,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 16, color: Color(0xFF6E5560)),
      ),
    ],
  );
}

