import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  const AppTheme._();

  static const Color masalaBrown = Color(0xFF5B341E);
  static const Color cardCream = Color(0xFFFFF3D8);
  static const Color saffron = Color(0xFFFFB84D);
  static const Color terracotta = Color(0xFFC65A2E);
  static const Color deepTea = Color(0xFF32180F);

  static ThemeData get light {
    final textTheme = GoogleFonts.baloo2TextTheme();

    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: const Color(0xFFFFE7B8),
      colorScheme: ColorScheme.fromSeed(
        seedColor: terracotta,
        primary: terracotta,
        secondary: saffron,
        surface: cardCream,
        onPrimary: Colors.white,
        onSurface: masalaBrown,
      ),
      textTheme: textTheme.apply(bodyColor: masalaBrown, displayColor: deepTea),
    );
  }
}
