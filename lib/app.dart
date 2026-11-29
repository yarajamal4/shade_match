import 'package:flutter/material.dart';

import 'core/constants.dart';
import 'screens/start_page.dart';

class ShadeMatchApp extends StatelessWidget {
  const ShadeMatchApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'ShadeMatch',
    theme: ThemeData(
      useMaterial3: true,
      colorSchemeSeed: plum,
      scaffoldBackgroundColor: blush,
      textTheme: ThemeData.light().textTheme.apply(
        bodyColor: const Color(0xFF3B2431),
        displayColor: plum,
      ),
    ),
    home: const StartPage(),
  );
}
