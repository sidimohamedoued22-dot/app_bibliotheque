import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract class ThemePerso {
  // Garde le mode choisi. Quand on change sa valeur, toute l'application se met à jour.
  static final ValueNotifier<ThemeMode> modeActuel =
      ValueNotifier<ThemeMode>(ThemeMode.light);

  // Les couleurs de la marque Relais
  static const Color marine = Color(0xFF1F2A6D);
  static const Color bleu = Color(0xFF1C75BC);
  static const Color cyan = Color(0xFF2BB3E6);
  static const Color vert = Color(0xFF8DC63F);
  static const Color nuit = Color(0xFF0A0F26);
  static const Color fondClair = Color(0xFFF3F7FC);

  // Dégradé des boutons
  static const List<Color> degradeBouton = [marine, bleu];

  // Dégradé de la barre du haut
  static List<Color> degradeBarre(bool sombre) {
    if (sombre) {
      return const [Color(0xFF141C55), Color(0xFF17447F), Color(0xFF0E5875)];
    }
    return const [marine, Color(0xFF1B63B0), Color(0xFF0F7FA6)];
  }

  // Dégradé du fond des pages
  static List<Color> degradeFond(bool sombre) {
    if (sombre) {
      return const [Color(0xFF0F1944), nuit, Color(0xFF08141D)];
    }
    return const [Color(0xFFE3F0FB), fondClair, Color(0xFFF0F7EC)];
  }

  // Les dégradés des cartes de matières (l'accueil les utilise l'un après l'autre)
  static const List<List<Color>> degradesCartes = [
    [Color(0xFF1F2A6D), Color(0xFF2B63C4)],
    [Color(0xFF0B5B87), Color(0xFF1196B8)],
    [Color(0xFF0B6B66), Color(0xFF1E8E57)],
    [Color(0xFF2E6411), Color(0xFF55891A)],
    [Color(0xFF1E2468), Color(0xFF4349A0)],
    [Color(0xFF0D4E86), Color(0xFF14759A)],
  ];

  // Les couleurs du mode clair
  static const ColorScheme _schemaClair = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF1A66B0),
    onPrimary: Colors.white,
    primaryContainer: Color(0xFFE3EFFC),
    onPrimaryContainer: marine,
    secondary: Color(0xFF1E4FA5),
    onSecondary: Colors.white,
    tertiary: vert,
    error: Color(0xFFC62828),
    onError: Colors.white,
    surface: Colors.white,
    onSurface: Color(0xFF1E2533),
    onSurfaceVariant: Color(0xFF667085),
    outline: Color(0xFFE1E8F2),
  );

  // Les couleurs du mode sombre
  static const ColorScheme _schemaSombre = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFF4CC3EE),
    onPrimary: nuit,
    primaryContainer: Color(0xFF1D3560),
    onPrimaryContainer: Color(0xFFA9DEFF),
    secondary: Color(0xFF9DB2FF),
    onSecondary: nuit,
    tertiary: vert,
    error: Color(0xFFF87171),
    onError: nuit,
    surface: Color(0xFF131B42),
    onSurface: Color(0xFFF3F6FF),
    onSurfaceVariant: Color(0xFFA3ABC7),
    outline: Color(0xFF252E62),
  );

  static final ThemeData modeClair = _construire(
    schema: _schemaClair,
    fondEcran: const Color(0xFFE3F0FB), // même couleur que le haut du dégradé
    tiroir: Colors.white,
  );

  static final ThemeData modeSombre = _construire(
    schema: _schemaSombre,
    fondEcran: const Color(0xFF0F1944),
    tiroir: const Color(0xFF1B2455),
  );

  static ThemeData _construire({
    required ColorScheme schema,
    required Color fondEcran,
    required Color tiroir,
  }) {
    final bool sombre = schema.brightness == Brightness.dark;
    final TextStyle texteBouton =
        GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600);

    return ThemeData(
      useMaterial3: true,
      colorScheme: schema,
      scaffoldBackgroundColor: fondEcran,
      textTheme: GoogleFonts.interTextTheme().apply(
        bodyColor: schema.onSurface,
        displayColor: schema.onSurface,
      ),

      // Barre du haut : transparente, le dégradé est dessiné par barre_app.dart
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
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

      // Bouton à contour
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

      // Messages en bas de l'écran
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: sombre ? const Color(0xFF1B2455) : Colors.white,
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
