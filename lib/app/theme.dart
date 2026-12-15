import 'package:flutter/material.dart';

/// Dark Material 3 theme with the Titan orange accent.
ThemeData buildTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: const Color(0xFFFF6A3D),
    brightness: Brightness.dark,
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: const Color(0xFF0E0F12),
    appBarTheme: const AppBarTheme(centerTitle: false),
  );
}
