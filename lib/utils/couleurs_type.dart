import 'package:flutter/material.dart';

// Chaque type de document a ses couleurs (Cours, TD, TP, Épreuves).
// "sombre" = true quand l'application est en mode sombre.
abstract class CouleursType {
  // Couleur claire des petites barres (graphique des cartes de l'accueil)
  static Color barre(String type) {
    switch (type) {
      case 'Cours':
        return const Color(0xFFB4C0FF);
      case 'TD':
        return const Color(0xFF8EE6FF);
      case 'TP':
        return const Color(0xFFB9E86B);
      default: // Épreuves
        return const Color(0xFFE3E0FF);
    }
  }

  // Couleur de fond douce (pastilles, boutons de type)
  static Color fond(String type, bool sombre) {
    switch (type) {
      case 'Cours':
        return sombre ? const Color(0xFF1F2D66) : const Color(0xFFE5EEFF);
      case 'TD':
        return sombre ? const Color(0xFF0F3E58) : const Color(0xFFDDF3FC);
      case 'TP':
        return sombre ? const Color(0xFF26401A) : const Color(0xFFEAF6DA);
      default:
        return sombre ? const Color(0xFF2C2F63) : const Color(0xFFE5E6F5);
    }
  }

  // Couleur du texte sur ce fond
  static Color texte(String type, bool sombre) {
    switch (type) {
      case 'Cours':
        return sombre ? const Color(0xFF8FA8FF) : const Color(0xFF1F4FA8);
      case 'TD':
        return sombre ? const Color(0xFF5FD0F2) : const Color(0xFF0B6E8E);
      case 'TP':
        return sombre ? const Color(0xFFA6DC5A) : const Color(0xFF3F7A10);
      default:
        return sombre ? const Color(0xFFAAB0F5) : const Color(0xFF1F2A6D);
    }
  }

  // Dégradé du carré d'icône d'un document
  static List<Color> degrade(String type) {
    switch (type) {
      case 'Cours':
        return const [Color(0xFF1F2A6D), Color(0xFF2B63C4)];
      case 'TD':
        return const [Color(0xFF0B6A93), Color(0xFF18A0C8)];
      case 'TP':
        return const [Color(0xFF3C7A12), Color(0xFF76B82E)];
      default:
        return const [Color(0xFF1E2268), Color(0xFF4A50A8)];
    }
  }
}
