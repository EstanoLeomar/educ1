import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const cream = Color(0xFFFFF6DC);
  static const parchment = Color(0xFFFCEFC8);
  static const parchmentDark = Color(0xFFE6C98A);
  static const wood = Color(0xFF9A6330);
  static const woodDark = Color(0xFF5E3A1A);
  static const woodLight = Color(0xFFC08A4E);
  static const purple = Color(0xFF6C3FC5);
  static const purpleDark = Color(0xFF4A2793);
  static const purpleLight = Color(0xFF8A62E0);
  static const yellow = Color(0xFFFFC61A);
  static const yellowDark = Color(0xFFC98F00);
  static const orange = Color(0xFFFF8A1F);
  static const orangeDark = Color(0xFFB85A00);
  static const green = Color(0xFF3FAE49);
  static const greenDark = Color(0xFF247A2E);
  static const greenLight = Color(0xFFE3F6DD);
  static const blue = Color(0xFF2E9BE6);
  static const blueDark = Color(0xFF1C69A5);
  static const red = Color(0xFFE5483B);
  static const redDark = Color(0xFF9F2C22);
  static const ink = Color(0xFF3B2A1A);
  static const inkSoft = Color(0xFF7A6248);
}

class AppText {
  static TextStyle heading(double size, {Color color = AppColors.ink}) =>
      GoogleFonts.fredoka(fontSize: size, fontWeight: FontWeight.w600, color: color);

  static TextStyle body(double size,
          {Color color = AppColors.ink, FontWeight weight = FontWeight.w600}) =>
      GoogleFonts.nunito(fontSize: size, fontWeight: weight, color: color, height: 1.35);
}

ThemeData buildAppTheme() {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.purple),
  );
  return base.copyWith(
    textTheme: GoogleFonts.nunitoTextTheme(base.textTheme),
    scaffoldBackgroundColor: AppColors.cream,
    snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
  );
}
