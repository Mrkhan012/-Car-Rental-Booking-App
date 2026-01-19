import 'package:flutter/material.dart';

class AppColors {
  // Primary colors
  static const Color primary = Color(0xFF6C63FF);
  static const Color secondary = Color(0xFF3F3D56);
  static const Color accent = Color(0xFFFF6584);

  // Background colors
  static const Color darkBackground = Color(0xFF0F0F1E);
  static const Color cardBackground = Color(0xFF1A1A2E);

  // Text colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0B0B0);

  // Status colors
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFFF5252);
  static const Color warning = Color(0xFFFFB74D);

  // Gradient colors
  static List<Color> backgroundGradient = [
    const Color(0xFF0F0F1E),
    const Color(0xFF1A1A2E),
    const Color(0xFF16213E),
  ];

  static List<Color> primaryGradient = [
    const Color(0xFF6C63FF),
    const Color(0xFF3F3D56),
  ];

  static List<Color> cardGradient = [
    const Color(0xFF2D2D44),
    const Color(0xFF1A1A2E),
  ];
}
