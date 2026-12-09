import 'package:flutter/material.dart';

/// Colors used across the app, kept in one place so the look is easy to tweak.
class AppColors {
  AppColors._();

  static const Color backgroundTop = Color(0xFF1E2C64);
  static const Color backgroundBottom = Color(0xFF9D3FE1);
  static const Color accentPurple = Color(0xFF9D3FE1);
  static const Color accentBlue = Color(0xFF4A4FE1);

  static const LinearGradient background = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [backgroundTop, backgroundBottom],
  );

  static const LinearGradient highlight = LinearGradient(
    colors: [accentPurple, accentBlue],
  );

  static Color glass(double alpha) => Colors.white.withValues(alpha: alpha);
}
