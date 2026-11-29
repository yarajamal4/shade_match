import 'package:flutter/material.dart';

import '../core/constants.dart';
import '../models/look.dart';
import '../data/palette_data.dart';
import '../utils/navigation.dart';
import '../widgets/avatar.dart';
import '../widgets/bg.dart';
import '../widgets/heading.dart';
import '../widgets/p_button.dart';
import '../widgets/stagger.dart';
import 'matches_page.dart';

class UndertonePage extends StatefulWidget {
  final Choice ch;
  const UndertonePage(this.ch, {super.key});
  @override
  State<UndertonePage> createState() => _UndertonePageState();
}

class _UndertonePageState extends State<UndertonePage> {
  static const tones = [
    ('Warm', Color(0xFFB98B66)),
    ('Cool', Color(0xFF8E73B5)),
    ('Neutral', Color(0xFF8A6F5E)),
  ];

  @override
  Widget build(BuildContext context) {
    final skin = skinTones[widget.ch.skin].color;
    return Bg(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const Heading(
              'Know your undertone',
              'Select the one that\nmatches your skin tone',
            ),
            const SizedBox(height: 36),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                for (final t in tones)
                  Stagger(
                    1,
                    GestureDetector(
                      onTap: () => setState(() => widget.ch.undertone = t.$1),
                      child: Column(
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            width: widget.ch.undertone == t.$1 ? 112 : 96,
                            height: widget.ch.undertone == t.$1 ? 112 : 96,
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: widget.ch.undertone == t.$1
                                    ? plum
                                    : Colors.transparent,
                                width: 3,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: plum.withOpacity(.2),
                                  blurRadius: 18,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),
                            child: ClipOval(
                              child: Container(
                                color: Colors.white.withOpacity(.6),
                                child: Avatar(
                                  hijab: t.$2,
                                  outfit: t.$2,
                                  skin: skin,
                                  faceOnly: true,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            t.$1,
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: widget.ch.undertone == t.$1
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 30),
            const Text(
              'Skin tone',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Color(0xFF6E5560),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (int i = 0; i < skinTones.length; i++)
                  GestureDetector(
                    onTap: () => setState(() => widget.ch.skin = i),
                    child: AnimatedScale(
                      scale: widget.ch.skin == i ? 1.18 : 1,
                      duration: const Duration(milliseconds: 200),
                      child: Container(
                        width: 40,
                        height: 40,
                        margin: const EdgeInsets.symmetric(horizontal: 6),
                        decoration: BoxDecoration(
                          color: skinTones[i].color,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: widget.ch.skin == i ? plum : Colors.white,
                            width: 3,
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x26000000),
                              blurRadius: 8,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: PButton(
                'See your matches',
                () => go(context, MatchesPage(widget.ch)),
              ),
            ),
            const SizedBox(height: 28),
          ],
        ),
      ),
    );
  }
}
