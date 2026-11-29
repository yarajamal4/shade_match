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
import 'occasion_page.dart';

class MainColorPage extends StatefulWidget {
  final Choice ch;
  const MainColorPage(this.ch, {super.key});
  @override
  State<MainColorPage> createState() => _MainColorPageState();
}

class _MainColorPageState extends State<MainColorPage> {
  @override
  Widget build(BuildContext context) => Bg(
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        children: [
          const Heading(
            'Pick a main color',
            'Choose the color that\nis mostly in your outfit',
          ),
          const SizedBox(height: 28),
          Expanded(
            child: GridView.builder(
              itemCount: mainColors.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
              ),
              itemBuilder: (_, i) {
                final s = mainColors[i];
                final sel = widget.ch.main == s;
                return Stagger(
                  i ~/ 2,
                  GestureDetector(
                    onTap: () {
                      setState(() => widget.ch.main = s);
                      Future.delayed(const Duration(milliseconds: 280), () {
                        if (mounted) go(context, OccasionPage(widget.ch));
                      });
                    },
                    child: AnimatedScale(
                      scale: sel ? 1.08 : 1,
                      duration: const Duration(milliseconds: 200),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        decoration: BoxDecoration(
                          color: s.color,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: sel ? plum : Colors.transparent,
                            width: 3,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: s.color.withOpacity(.45),
                              blurRadius: sel ? 14 : 6,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: sel
                            ? const Icon(
                                Icons.check_rounded,
                                color: Colors.white,
                                size: 30,
                              )
                            : null,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 28),
        ],
      ),
    ),
  );
}
