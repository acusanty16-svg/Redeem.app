import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RedeemTheme {
  static const Color obsidianBlack = Color(0xFF000000);
  static const Color carbonDarkGrey = Color(0xFF121212);
  static const Color cardDarkSurface = Color(0xFF1E1E1E);
  static const Color pureGraceWhite = Color(0xFFFFFFFF);
  static const Color lightBackground = Color(0xFFF8FAFC);
  static const Color silverMutedGrey = Color(0xFFA1A1AA);
  static const Color streakEmerald = Color(0xFF10B981);

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: obsidianBlack,
      primaryColor: pureGraceWhite,
      colorScheme: const ColorScheme.dark(
        primary: pureGraceWhite,
        secondary: streakEmerald,
        surface: carbonDarkGrey,
      ),
      textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme).copyWith(
        displayLarge: GoogleFonts.plusJakartaSans(
          color: pureGraceWhite,
          fontWeight: FontWeight.w700,
        ),
        titleLarge: GoogleFonts.plusJakartaSans(
          color: pureGraceWhite,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
        ),
        bodyLarge: GoogleFonts.inter(
          color: pureGraceWhite,
          fontSize: 16,
          height: 1.6,
        ),
        bodyMedium: GoogleFonts.inter(
          color: silverMutedGrey,
          fontSize: 14,
        ),
      ),
    );
  }
}
