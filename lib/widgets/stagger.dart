import 'package:flutter/material.dart';

class Stagger extends StatelessWidget {
  final int i;
  final Widget child;
  const Stagger(this.i, this.child, {super.key});
  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: 0, end: 1),
    duration: Duration(milliseconds: 450 + i * 60),
    curve: Curves.easeOut,
    builder: (_, v, c) => Opacity(
      opacity: v,
      child: Transform.translate(offset: Offset(0, 24 * (1 - v)), child: c),
    ),
    child: child,
  );
}
 