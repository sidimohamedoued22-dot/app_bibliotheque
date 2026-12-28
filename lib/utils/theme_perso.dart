import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract class ThemePerso {
  // Garde le mode choisi. Quand on change sa valeur, toute l'application se met à jour.
  static final ValueNotifier<ThemeMode> modeActuel =
      ValueNotifier<ThemeMode>(ThemeMode.light);

  // Couleurs de la marque Relais
  static const Color indigo = Color(0xFF4F46E5);
  static const Color turquoise = Color(0xFF14B8A6);
  static const Color ambre = Color(0xFFF59E0B);
  static const Color rose = Color(0xFFF43F5E);
  static const Color nuit = Color(0xFF0F1020);
  static const Color fondClair = Color(0xFFF5F6FB);

  // Les couleurs du mode clair
  static const ColorScheme _schemaClair = ColorScheme(
    brightness: Brightness.light,
    primary: indigo,
    onPrimary: Colors.white,
    primaryContainer: Color(0xFFEEF0FF),
    onPrimaryContainer: Color(0xFF3730A3),
    secondary: turquoise,
    onSecondary: Colors.white,
    tertiary: ambre,
    error: Color(0xFFC62828),
    onError: Colors.white,
    surface: Colors.white,
    onSurface: Color(0xFF1F2937),
    onSurfaceVariant: Color(0xFF6B7280),
    outline: Color(0xFFE5E7EB),
  );

  // Les couleurs du mode sombre
  static const ColorScheme _schemaSombre = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFF818CF8),
    onPrimary: nuit,
    primaryContainer: Color(0xFF2E3163),
    onPrimaryContainer: Color(0xFFC7D2FE),
    secondary: Color(0xFF2DD4BF),
    onSecondary: nuit,
    tertiary: Color(0xFFFBBF24),
    error: Color(0xFFF87171),
    onError: nuit,
    surface: Color(0xFF1B1D33),
    onSurface: Color(0xFFF3F4F6),
    onSurfaceVariant: Color(0xFF9CA3AF),
    outline: Color(0xFF33365A),
  );

  static final ThemeData modeClair = _construire(
    schema: _schemaClair,
    fond: fondClair,
    barre: indigo,
    tiroir: Colors.white,
    boutonGriseFond: const Color(0xFFD9DBE7),
    boutonGriseTexte: const Color(0xFF6B7280),
  );

  static final ThemeData modeSombre = _construire(
    schema: _schemaSombre,
    fond: nuit,
    barre: const Color(0xFF1B1D33),
    tiroir: const Color(0xFF25284A),
    boutonGriseFond: const Color(0xFF2D3057),
    boutonGriseTexte: const Color(0xFF9CA3AF),
  );

  // Construit un thème complet à partir des couleurs données
  static ThemeData _construire({
    required ColorScheme schema,
    required Color fond,
    required Color barre,
    required Color tiroir,
    required Color boutonGriseFond,
    required Color boutonGriseTexte,
  }) {
    final bool sombre = schema.brightness == Brightness.dark;
    final TextStyle texteBouton =
        GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600);

    return ThemeData(
      useMaterial3: true,
      colorScheme: schema,
      scaffoldBackgroundColor: fond,
      textTheme: GoogleFonts.interTextTheme().apply(
        bodyColor: schema.onSurface,
        displayColor: schema.onSurface,
      ),

      // Barre du haut
      appBarTheme: AppBarTheme(
        backgroundColor: barre,
        foregroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        titleTextStyle: GoogleFonts.poppins(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),

      // Menu de gauche
      drawerTheme: DrawerThemeData(
        backgroundColor: tiroir,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.horizontal(right: Radius.circular(28)),
        ),
      ),

      dividerTheme: DividerThemeData(color: schema.outline, thickness: 1, space: 1),

      // Bouton principal
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: schema.primary,
          foregroundColor: schema.onPrimary,
          disabledBackgroundColor: boutonGriseFond,
          disabledForegroundColor: boutonGriseTexte,
          elevation: 0,
          minimumSize: const Size(64, 52),
          padding: const EdgeInsets.symmetric(horizontal: 24),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: texteBouton,
        ),
      ),

      // Bouton secondaire (contour)
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: schema.primary,
          side: BorderSide(color: schema.primary),
          minimumSize: const Size(64, 48),
          padding: const EdgeInsets.symmetric(horizontal: 24),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: texteBouton,
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: schema.primary,
          textStyle: texteBouton,
        ),
      ),

      // Bouton flottant "+"
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: schema.primary,
        foregroundColor: schema.onPrimary,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),

      // Messages en bas de l'écran
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: sombre ? const Color(0xFF25284A) : Colors.white,
        elevation: 6,
        contentTextStyle: GoogleFonts.inter(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: schema.onSurface,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: schema.outline),
        ),
      ),
    );
  }
}
