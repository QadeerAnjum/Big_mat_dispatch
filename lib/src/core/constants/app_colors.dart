import 'package:flutter/material.dart';

class AppColors {
  // Primary colors: Black, Orange, Purple
  static const Color black = Color(0xFF000000);
  static const Color orange = Color(0xFFFF6B35); // Vibrant orange
  static const Color purple = Color(0xFF9D4EDD); // Vibrant purple
  
  // Dark mode variations
  static const Color darkBackground = Color(0xFF0A0A0A);
  static const Color darkSurface = Color(0xFF1A1A1A);
  static const Color darkCard = Color(0xFF1F1F1F);
  static const Color darkBorder = Color(0xFF2A2A2A);
  static const Color scaffold = darkCard;
  
  // Text colors for dark mode
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0B0B0);
  static const Color textTertiary = Color(0xFF808080);
  
  // Accent variations
  static const Color orangeLight = Color(0xFFFF8C5A);
  static const Color orangeDark = Color(0xFFE55A2B);
  static const Color purpleLight = Color(0xFFB77EE8);
  static const Color purpleDark = Color(0xFF7B2CBE);
  
  // Muted backgrounds for cards/badges
  static const Color mutedOrange = Color(0x33FF6B35); // 20% opacity
  static const Color mutedPurple = Color(0x339D4EDD); // 20% opacity
  static const Color mutedBlack = Color(0x33000000); // 20% opacity
  static const Color darkCard70 = Color(0xB31F1F1F); // 70% opacity darkCard
  
  // Alias for border (using darkBorder)
  static const Color border = darkBorder;
  
  // Accent colors (aliases for consistency)
  static const Color accentOrange = orange;
  static const Color accentPurple = purple;

  static const LinearGradient backgroundGradient = LinearGradient(
    colors: [
      Color(0xFF000000),
      Color(0xFF1A0A1A),
      Color(0xFF0A0A0A),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient orangeGradient = LinearGradient(
    colors: [orange, orangeDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient purpleGradient = LinearGradient(
    colors: [purple, purpleDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const BoxShadow elevatedShadow = BoxShadow(
    color: Color.fromRGBO(0, 0, 0, 0.5),
    offset: Offset(0, 8),
    blurRadius: 24,
    spreadRadius: 0,
  );

  static BoxDecoration cardDecoration({BorderRadius? radius}) {
    return BoxDecoration(
      color: darkCard,
      borderRadius: radius ?? BorderRadius.circular(20),
      border: Border.all(color: darkBorder, width: 1),
      boxShadow: const [
        BoxShadow(
          color: Color.fromRGBO(0, 0, 0, 0.3),
          blurRadius: 16,
          offset: Offset(0, 4),
        ),
      ],
    );
  }
}
