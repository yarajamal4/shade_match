import 'package:flutter/material.dart';

import '../core/constants.dart';

class PButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final bool light;
  final bool compact;
  const PButton(
    this.label,
    this.onTap, {
    super.key,
    this.light = false,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final fg = light ? plum : Colors.white;
    final content = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: TextStyle(
            color: fg,
            fontSize: compact ? 14 : 17,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(width: compact ? 6 : 8),
        Icon(Icons.arrow_forward_rounded, color: fg, size: compact ? 17 : 20),
      ],
    );
    return AnimatedOpacity(
      opacity: onTap == null ? .4 : 1,
      duration: const Duration(milliseconds: 250),
      child: Material(
        color: light ? rose.withOpacity(.8) : plum,
        borderRadius: BorderRadius.circular(30),
        elevation: light ? 0 : 6,
        shadowColor: plum.withOpacity(.4),
        child: InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: onTap,
          child: Container(
            height: compact ? 46 : 54,
            alignment: Alignment.center,
            padding: EdgeInsets.symmetric(horizontal: compact ? 10 : 0),
            child: compact
                ? FittedBox(fit: BoxFit.scaleDown, child: content)
                : content,
          ),
        ),
      ),
    );
  }
}
