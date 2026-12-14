import 'package:flutter/material.dart';

/// App color constants with calm, editorial Warm Alabaster & Forest Sage palette
class AppColors {
  // Primary Colors (Deep Forest Sage)
  static const Color primary = Color(0xFF1F4E43);
  static const Color primaryDark = Color(0xFF163830);
  static const Color primaryLight = Color(0xFF2E6B5C);

  // Accent Colors (Muted editorial tones)
  static const Color accentIndigo = Color(0xFF3B5B8C);
  static const Color accentViolet = Color(0xFF6B5B8C);
  static const Color accentEmerald = Color(0xFF15803D);
  static const Color accentAmber = Color(0xFFB45309);
  static const Color accentPink = Color(0xFF9D4E63);

  // Background Colors (Calm Warm Stone & Soft Ivory Cards - zero glare)
  static const Color background = Color(0xFFECEAE4);
  static const Color backgroundAlt = Color(0xFFE3E0D8);
  static const Color surface = Color(0xFFF8F7F3);
  static const Color surfaceLight = Color(0xFFE6E3DC);
  static const Color surfaceCard = Color(0xFFF8F7F3);

  // Text Colors (Rich, high-contrast Charcoal Ink & Slate)
  static const Color textPrimary = Color(0xFF111827);
  static const Color textSecondary = Color(0xFF374151);
  static const Color textTertiary = Color(0xFF4B5563);

  // Border & Surface Helpers
  static Color get glassSurface => surface;
  static const Color glassBorder = Color(0xFFD6D3CB);
  static Color get glassHighlight => primary.withValues(alpha: 0.08);
  static Color get glassBorderHover => primary.withValues(alpha: 0.45);

  // Gradients (Subtle, restrained)
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF1F4E43), Color(0xFF2E6B5C)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient heroTextGradient = LinearGradient(
    colors: [Color(0xFF18181B), Color(0xFF27272A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFF1F4E43), Color(0xFF3B5B8C)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient emeraldGradient = LinearGradient(
    colors: [Color(0xFF15803D), Color(0xFF1F4E43)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static LinearGradient get glassGradient => const LinearGradient(
        colors: [Color(0xFFFFFFFF), Color(0xFFFAF9F6)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );

  static LinearGradient get cardDarkGradient => const LinearGradient(
        colors: [Color(0xFFFFFFFF), Color(0xFFFAF9F6)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );

  // Soft Paper Shadows
  static List<BoxShadow> get primaryShadow => [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.08),
          blurRadius: 20,
          offset: const Offset(0, 8),
        ),
      ];

  static List<BoxShadow> get glowShadow => [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.05),
          blurRadius: 16,
          offset: const Offset(0, 4),
        ),
      ];

  static List<BoxShadow> get glassShadow => [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.05),
          blurRadius: 20,
          offset: const Offset(0, 6),
        ),
      ];
}
