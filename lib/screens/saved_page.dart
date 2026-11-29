import 'package:flutter/material.dart';

import '../core/constants.dart';
import '../models/look.dart';
import '../state/saved_looks.dart';
import '../widgets/avatar.dart';
import '../widgets/bg.dart';
import '../widgets/stagger.dart';

class SavedPage extends StatelessWidget {
  const SavedPage({super.key});
  @override
  Widget build(BuildContext context) => Bg(
    child: Column(
      children: [
        const Text(
          'Saved Looks',
          style: TextStyle(
            fontFamily: 'serif',
            fontSize: 28,
            fontWeight: FontWeight.w700,
            color: plum,
          ),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: ValueListenableBuilder<List<Look>>(
            valueListenable: savedLooks,
            builder: (_, looks, __) => looks.isEmpty
                ? const Center(
                    child: Text(
                      'No saved looks yet ♥\nSave one from your matches.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: Color(0xFF6E5560)),
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: looks.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 16,
                          crossAxisSpacing: 16,
                          childAspectRatio: .6,
                        ),
                    itemBuilder: (_, i) {
                      final l = looks[i];
                      return Stagger(
                        i,
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(.8),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Column(
                            children: [
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.fromLTRB(
                                    8,
                                    10,
                                    8,
                                    0,
                                  ),
                                  child: Avatar(
                                    hijab: l.hijab,
                                    outfit: l.outfit,
                                    skin: l.skin,
                                    pants: l.pants,
                                    shoes: l.shoes,
                                    bag: l.bag,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.fromLTRB(10, 6, 4, 6),
                                child: Row(
                                  children: [
                                    for (final c in l.palette)
                                      Container(
                                        width: 13,
                                        height: 13,
                                        margin: const EdgeInsets.only(right: 3),
                                        decoration: BoxDecoration(
                                          color: c,
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: Colors.black12,
                                          ),
                                        ),
                                      ),
                                    const Spacer(),
                                    IconButton(
                                      visualDensity: VisualDensity.compact,
                                      icon: const Icon(
                                        Icons.delete_outline_rounded,
                                        color: plum,
                                      ),
                                      onPressed: () =>
                                          savedLooks.value = [...looks]
                                            ..removeAt(i),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(.7),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _nav(
                Icons.home_rounded,
                'Home',
                false,
                () => Navigator.of(context).popUntil((r) => r.isFirst),
              ),
              _nav(Icons.favorite_rounded, 'Saved', true, () {}),
              _nav(
                Icons.settings_rounded,
                'Settings',
                false,
                () => ScaffoldMessenger.of(context)
                    .showSnackBar(const SnackBar(content: Text('Coming soon'))),
              ),
            ],
          ),
        ),
      ],
    ),
  );

  Widget _nav(IconData i, String t, bool on, VoidCallback f) => GestureDetector(
    onTap: f,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(i, color: on ? plum : Colors.black38),
        Text(
          t,
          style: TextStyle(fontSize: 12, color: on ? plum : Colors.black45),
        ),
      ],
    ),
  );
}
