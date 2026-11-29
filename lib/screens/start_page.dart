import 'package:flutter/material.dart';

import '../core/constants.dart';
import '../models/look.dart';
import '../data/palette_data.dart';
import '../utils/navigation.dart';
import '../widgets/avatar.dart';
import '../widgets/bg.dart';
import '../widgets/p_button.dart';
import '../widgets/stagger.dart';
import 'main_color_page.dart';

class StartPage extends StatelessWidget {
  const StartPage({super.key});
  @override
  Widget build(BuildContext context) => Bg(
    back: false,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        children: [
          const SizedBox(height: 16),
          Stagger(
            0,
            const Icon(Icons.checkroom_rounded, size: 46, color: plum),
          ),
          Stagger(
            1,
            const Text(
              'ShadeMatch',
              style: TextStyle(
                fontFamily: 'serif',
                fontSize: 42,
                fontWeight: FontWeight.w700,
                color: plum,
              ),
            ),
          ),
          Stagger(
            2,
            const Text(
              'Outfit Color Assistant',
              style: TextStyle(fontSize: 17),
            ),
          ),
          const SizedBox(height: 6),
          Stagger(
            3,
            const Text(
              'Find your perfect combinations ✨',
              style: TextStyle(fontSize: 15, color: Color(0xFF6E5560)),
            ),
          ),
          const Spacer(),
          Stagger(
            4,
            Container(
              width: 230,
              height: 330,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFFFFF7F7), Color(0xFFF2DCE3)],
                ),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(115),
                  bottom: Radius.circular(28),
                ),
                boxShadow: [
                  BoxShadow(
                    color: plum.withOpacity(.16),
                    blurRadius: 30,
                    offset: const Offset(0, 14),
                  ),
                ],
              ),
              child: Avatar(
                hijab: const Color(0xFF8A8279),
                outfit: const Color(0xFFC9B49C),
                skin: skinTones[1].color,
              ),
            ),
          ),
          const Spacer(),
          Stagger(
            5,
            PButton('Start', () => go(context, MainColorPage(Choice()))),
          ),
          const SizedBox(height: 28),
        ],
      ),
    ),
  );
}
