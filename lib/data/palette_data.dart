import 'package:flutter/material.dart';

import '../models/swatch.dart';

// ---------- Main (top) colors ----------
const mainColors = [
  Sw('Beige', Color(0xFFE0CBBB)),
  Sw('Rose', Color(0xFFD4949B)),
  Sw('Mauve', Color(0xFF8E5C6E)),
  Sw('Burgundy', Color(0xFF6F3445)),
  Sw('Olive', Color(0xFF6B7A32)),
  Sw('Sage', Color(0xFF9DB28F)),
  Sw('Navy', Color(0xFF1F3351)),
  Sw('Steel Blue', Color(0xFF4B6E94)),
  Sw('Soft Plum', Color(0xFF9A7BB5)),
  Sw('Sky', Color(0xFFB5C8DD)),
  Sw('Cream', Color(0xFFF2E6D3)),
  Sw('Grey', Color(0xFF9A9A9A)),
  Sw('Black', Color(0xFF1A1A1A)),
  Sw('Wood', Color(0xFF6A4531)),
  Sw('Caramel', Color(0xFFC49A6C)),
  Sw('Blush', Color(0xFFE4BCBC)),
];

// ---------- Skin tones ----------
const skinTones = [
  Sw('Fair', Color(0xFFF6DCCB)),
  Sw('Light', Color(0xFFF0C9A8)),
  Sw('Medium', Color(0xFFDDA77B)),
  Sw('Tan', Color(0xFFC58C5E)),
  Sw('Brown', Color(0xFF9A6340)),
  Sw('Deep', Color(0xFF6B4130)),
];

// ---------- Hijab combos (from your hijab + outfit image) ----------
const paleBrown = Sw('Pale Brown', Color(0xFFE6DFD6));
const mocha = Sw('Mocha', Color(0xFFB5A69B));
const dustyRose = Sw('Dusty Rose', Color(0xFFC9A6BE));
const beige = Sw('Beige', Color(0xFFE4DED6));
const woodS = Sw('Wood', Color(0xFF6F6168));
const greyS = Sw('Grey', Color(0xFF8794A3));
const caramelS = Sw('Caramel', Color(0xFFC9AE79));
const creamS = Sw('Cream', Color(0xFFF2E8DA));

final Map<String, List<Sw>> hijabFor = {
  'Soft Plum': [paleBrown, mocha, dustyRose],
  'Olive': [beige, woodS, greyS],
  'Wood': [mocha, dustyRose, caramelS],
  'Burgundy': [creamS, mocha, dustyRose],
  'Mauve': [creamS, paleBrown, mocha],
  'Navy': [creamS, greyS, dustyRose],
  'Beige': [woodS, mocha, caramelS],
  'Black': [creamS, dustyRose, greyS],
};
const defaultHijabs = [creamS, mocha, dustyRose];

// ---------- Pants ----------
const pantsList = [
  Sw('Black', Color(0xFF2B2B2E)),
  Sw('Taupe', Color(0xFFB9A58F)),
  Sw('Cream', Color(0xFFEDE3D3)),
  Sw('Wood', Color(0xFF6A4531)),
  Sw('Navy', Color(0xFF1F3351)),
];

// ---------- Shoes (by occasion) ----------
const shoesFor = {
  'Casual': [
    Sw('Cream', Color(0xFFF2E8DA)),
    Sw('Nude', Color(0xFFD9BFAE)),
    Sw('White', Color(0xFFFFFFFF)),
  ],
  'Party': [
    Sw('Gold', Color(0xFFD4AF5F)),
    Sw('Nude', Color(0xFFD9BFAE)),
    Sw('Black', Color(0xFF1A1A1A)),
  ],
  'Formal': [
    Sw('Black', Color(0xFF1A1A1A)),
    Sw('Brown', Color(0xFF6A4531)),
    Sw('Nude', Color(0xFFD9BFAE)),
  ],
};

List<Sw> shoeOptions(String occasion) {
  final l = [...shoesFor[occasion]!];
  for (final x in const [
    Sw('White', Color(0xFFFFFFFF)),
    Sw('Black', Color(0xFF1A1A1A)),
  ]) {
    if (!l.any((y) => y.name == x.name)) l.add(x);
  }
  return l;
}

// ---------- Bag (by undertone) ----------
const bagFor = {
  'Warm': [
    Sw('Caramel', Color(0xFFC49A6C)),
    Sw('Cream', Color(0xFFF2E8DA)),
    Sw('Brown', Color(0xFF6A4531)),
  ],
  'Cool': [
    Sw('Grey', Color(0xFFB8BEC6)),
    Sw('Lavender', Color(0xFFB7A3D1)),
    Sw('Mauve', Color(0xFF8E5C6E)),
  ],
  'Neutral': [
    Sw('Cream', Color(0xFFF2E8DA)),
    Sw('Black', Color(0xFF1A1A1A)),
    Sw('Nude', Color(0xFFD9BFAE)),
  ],
};
