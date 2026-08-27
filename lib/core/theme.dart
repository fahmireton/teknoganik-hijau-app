import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Brand palette (matched to hijau-seed-hub Lovable design)
  static const Color forest = Color(0xFF1A4D2E);      // deep forest green
  static const Color primary = Color(0xFF3D9E40);     // fresh mid-green
  static const Color leaf = Color(0xFF56B75A);        // leaf green
  static const Color amberCta = Color(0xFFFFB300);    // amber CTA
  static const Color amberCtaFg = Color(0xFF3E2000);  // amber foreground
  static const Color whatsapp = Color(0xFF25D366);    // WhatsApp green
  static const Color background = Color(0xFFF9FBE7);  // cream background
  static const Color cardBg = Color(0xFFFFFFFF);      // card white
  static const Color secondary = Color(0xFFEBF3E8);   // light green-grey
  static const Color muted = Color(0xFF8A9E8D);       // muted foreground
  static const Color border = Color(0xFFD8E8D4);      // border

  // Backward-compat aliases (used in existing screens)
  static const Color primaryGreen = primary;
  static const Color darkGreen = forest;
  static const Color backgroundCream = background;
  static const Color accentAmber = amberCta;

  static BoxShadow get shadowCard => BoxShadow(
    color: forest.withOpacity(0.06),
    blurRadius: 12,
    offset: const Offset(0, 2),
  );

  static BoxShadow get shadowSoft => BoxShadow(
    color: forest.withOpacity(0.12),
    blurRadius: 24,
    offset: const Offset(0, 6),
  );

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      primaryColor: primary,
      scaffoldBackgroundColor: background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        primary: primary,
        secondary: amberCta,
        surface: cardBg,
      ).copyWith(
        onPrimary: Colors.white,
        onSecondary: amberCtaFg,
      ),
      textTheme: GoogleFonts.poppinsTextTheme().copyWith(
        displayLarge: GoogleFonts.poppins(color: forest, fontWeight: FontWeight.w800, fontSize: 32),
        displayMedium: GoogleFonts.poppins(color: forest, fontWeight: FontWeight.w800, fontSize: 28),
        displaySmall: GoogleFonts.poppins(color: forest, fontWeight: FontWeight.w800, fontSize: 24),
        headlineLarge: GoogleFonts.poppins(color: forest, fontWeight: FontWeight.w800, fontSize: 22),
        headlineMedium: GoogleFonts.poppins(color: forest, fontWeight: FontWeight.w700, fontSize: 20),
        headlineSmall: GoogleFonts.poppins(color: forest, fontWeight: FontWeight.w700, fontSize: 18),
        titleLarge: GoogleFonts.poppins(color: forest, fontWeight: FontWeight.w700, fontSize: 16),
        titleMedium: GoogleFonts.poppins(color: forest, fontWeight: FontWeight.w600, fontSize: 14),
        bodyLarge: GoogleFonts.poppins(color: Colors.black87, fontSize: 14),
        bodyMedium: GoogleFonts.poppins(color: Colors.black87, fontSize: 13),
        bodySmall: GoogleFonts.poppins(color: muted, fontSize: 11),
        labelLarge: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 13),
        labelSmall: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.w600, letterSpacing: 0.5),
      ),
      cardTheme: CardThemeData(
        color: cardBg,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: border.withOpacity(0.6)),
        ),
        margin: EdgeInsets.zero,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: amberCta,
          foregroundColor: amberCtaFg,
          textStyle: GoogleFonts.poppins(fontWeight: FontWeight.w700, fontSize: 13),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
          elevation: 0,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: forest,
          side: BorderSide(color: border),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
          textStyle: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 13),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: background,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: primary, width: 2),
        ),
        hintStyle: GoogleFonts.poppins(color: muted, fontSize: 13),
      ),
      dividerColor: border,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
    );
  }
}
