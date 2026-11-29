import 'package:flutter/material.dart';

import 'swatch.dart';

class Look {
  final Color hijab, outfit, pants, shoes, bag, skin;
  final String title;
  Look({
    required this.hijab,
    required this.outfit,
    required this.pants,
    required this.shoes,
    required this.bag,
    required this.skin,
    required this.title,
  });
  List<Color> get palette => [hijab, outfit, pants, shoes, bag];
}

class Choice {
  Sw? main;
  String occasion = 'Party';
  String undertone = 'Cool';
  int skin = 1; // index in skinTones
}
