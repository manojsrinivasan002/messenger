import 'package:flutter/material.dart';

class AppTheme {
  static final lightMode = ThemeData(
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFF36343d)),
    useMaterial3: true,
    splashFactory: NoSplash.splashFactory,
  );
}
