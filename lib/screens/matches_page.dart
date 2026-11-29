import 'package:flutter/material.dart';

import '../core/constants.dart';
import '../models/swatch.dart';
import '../models/look.dart';
import '../data/palette_data.dart';
import '../state/saved_looks.dart';
import '../utils/navigation.dart';
import '../widgets/avatar.dart';
import '../widgets/bg.dart';
import '../widgets/heading.dart';
import '../widgets/p_button.dart';
import 'saved_page.dart';

class MatchesPage extends StatefulWidget {
  final Choice ch;
  const MatchesPage(this.ch, {super.key});
  @override
  State<MatchesPage> createState() => _MatchesPageState();
}

class _MatchesPageState extends State<MatchesPage> {
  int hi = 0, pi = 0, si = 0, bi = 0;

  @override
  Widget build(BuildContext context) {
    final ch = widget.ch;
    final main = ch.main!;
    final hijabs = hijabFor[main.name] ?? defaultHijabs;
    final pants = pantsList.where((x) => x.name != main.name).toList();
    final shoes = shoeOptions(ch.occasion);
    final bags = bagFor[ch.undertone]!;
    final hij = hijabs[hi % hijabs.length];
    final pan = pants[pi % pants.length];
    final sho = shoes[si % shoes.length];
    final bag = bags[bi % bags.length];
    final skin = skinTones[ch.skin].color;

    return Bg(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const Heading('Your color matches ✨', 'Tap any color to change it'),
            const SizedBox(height: 14),
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    flex: 5,
                    child: Column(
                      children: [
                        Expanded(
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [Color(0xFFFFF7F7), Color(0xFFF2DCE3)],
                              ),
                              borderRadius: BorderRadius.circular(36),
                              boxShadow: [
                                BoxShadow(
                                  color: plum.withOpacity(.14),
                                  blurRadius: 24,
                                  offset: const Offset(0, 10),
                                ),
                              ],
                            ),
                            child: Avatar(
                              hijab: hij.color,
                              outfit: main.color,
                              skin: skin,
                              pants: pan.color,
                              shoes: sho.color,
                              bag: bag.color,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${main.name} + ${hij.name}'.toUpperCase(),
                          style: const TextStyle(
                            fontSize: 11,
                            letterSpacing: 1.5,
                            fontWeight: FontWeight.w700,
                            color: plum,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 4,
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          _panel(
                            'Hijab',
                            hijabs,
                            hi % hijabs.length,
                            (i) => setState(() => hi = i),
                          ),
                          const SizedBox(height: 8),
                          _panel(
                            'Pants',
                            pants,
                            pi % pants.length,
                            (i) => setState(() => pi = i),
                          ),
                          const SizedBox(height: 8),
                          _panel(
                            'Shoes',
                            shoes,
                            si % shoes.length,
                            (i) => setState(() => si = i),
                          ),
                          const SizedBox(height: 8),
                          _panel(
                            'Bag',
                            bags,
                            bi % bags.length,
                            (i) => setState(() => bi = i),
                          ),
                          const SizedBox(height: 14),
                          PButton(
                            'Save Look',
                            () {
                              savedLooks.value = [
                                ...savedLooks.value,
                                Look(
                                  hijab: hij.color,
                                  outfit: main.color,
                                  pants: pan.color,
                                  shoes: sho.color,
                                  bag: bag.color,
                                  skin: skin,
                                  title: '${main.name} + ${hij.name}',
                                ),
                              ];
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  backgroundColor: plum,
                                  behavior: SnackBarBehavior.floating,
                                  content: Text('Look saved ♥'),
                                ),
                              );
                            },
                            light: true,
                            compact: true,
                          ),
                          const SizedBox(height: 8),
                          PButton(
                            'Try Another Look',
                            () => setState(() {
                              hi++;
                              pi++;
                              si++;
                              bi++;
                            }),
                            compact: true,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            TextButton.icon(
              onPressed: () => go(context, const SavedPage()),
              icon: const Icon(Icons.favorite_rounded, color: plum, size: 18),
              label: const Text('Saved looks', style: TextStyle(color: plum)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _panel(
    String title,
    List<Sw> items,
    int selected,
    void Function(int) onTap,
  ) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(.8),
      borderRadius: BorderRadius.circular(18),
      boxShadow: [BoxShadow(color: plum.withOpacity(.08), blurRadius: 12)],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (int i = 0; i < items.length; i++)
              GestureDetector(
                onTap: () => onTap(i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: items[i].color,
                    border: Border.all(
                      color: selected == i ? plum : Colors.black12,
                      width: selected == i ? 3 : 1,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    ),
  );
}
