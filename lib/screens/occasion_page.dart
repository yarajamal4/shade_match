import 'package:flutter/material.dart';

import '../core/constants.dart';
import '../models/swatch.dart';
import '../models/look.dart';
import '../data/palette_data.dart';
import '../state/saved_looks.dart';
import '../utils/navigation.dart';
import '../widgets/bg.dart';
import '../widgets/stagger.dart';
import '../widgets/p_button.dart';
import '../widgets/heading.dart';
import '../widgets/avatar.dart';
import 'undertone_page.dart';

class OccasionPage extends StatefulWidget {
  final Choice ch;
  const OccasionPage(this.ch, {super.key});
  @override
  State<OccasionPage> createState() => _OccasionPageState();
}

class _OccasionPageState extends State<OccasionPage> {
  static const items = [
    ('Casual', Icons.coffee_rounded, 'Relaxed everyday looks'),
    ('Party', Icons.celebration_rounded, 'Rich tones that stand out'),
    ('Formal', Icons.business_center_rounded, 'Elegant and refined'),
  ];
  @override
  Widget build(BuildContext context) => Bg(
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        children: [
          const Heading('Choose an occasion', "What's the occasion?"),
          const SizedBox(height: 30),
          for (int i = 0; i < items.length; i++)
            Stagger(
              i,
              GestureDetector(
                onTap: () {
                  setState(() => widget.ch.occasion = items[i].$1);
                  Future.delayed(const Duration(milliseconds: 280), () {
                    if (mounted) go(context, UndertonePage(widget.ch));
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.only(bottom: 18),
                  height: 100,
                  decoration: BoxDecoration(
                    color: widget.ch.occasion == items[i].$1
                        ? const Color(0xFFE9D8E6)
                        : Colors.white.withOpacity(.75),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: widget.ch.occasion == items[i].$1
                          ? plum
                          : Colors.transparent,
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: plum.withOpacity(.08),
                        blurRadius: 14,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 100,
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.horizontal(
                            left: Radius.circular(22),
                          ),
                          gradient: LinearGradient(
                            colors: [rose, plum.withOpacity(.55)],
                          ),
                        ),
                        child: Icon(items[i].$2, size: 40, color: Colors.white),
                      ),
                      const SizedBox(width: 18),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              items[i].$1,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              items[i].$3,
                              style: const TextStyle(color: Color(0xFF6E5560)),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        widget.ch.occasion == items[i].$1
                            ? Icons.check_circle_rounded
                            : Icons.circle_outlined,
                        color: plum,
                      ),
                      const SizedBox(width: 16),
                    ],
                  ),
                ),
              ),
            ),
          const Spacer(),

          const SizedBox(height: 28),
        ],
      ),
    ),
  );
}
