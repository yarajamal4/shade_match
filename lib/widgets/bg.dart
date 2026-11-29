import 'package:flutter/material.dart';

import '../core/constants.dart';

class Bg extends StatelessWidget {
  final Widget child;
  final bool back;
  const Bg({super.key, required this.child, this.back = true});
  @override
  Widget build(BuildContext context) => Scaffold(
    body: Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFFCF5F5), Color(0xFFF1DDE1)],
        ),
      ),
      child: Stack(
        children: [
          Positioned(top: -60, right: -40, child: _blob(200, .35)),
          Positioned(bottom: -80, left: -60, child: _blob(240, .25)),
          SafeArea(
            child: Column(
              children: [
                if (back)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back_rounded, color: plum),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                Expanded(child: child),
              ],
            ),
          ),
        ],
      ),
    ),
  );
  Widget _blob(double s, double o) => Container(
    width: s,
    height: s,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: rose.withOpacity(o),
    ),
  );
}
