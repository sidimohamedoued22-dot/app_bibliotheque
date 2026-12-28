import 'package:flutter/material.dart';

// Chaque type de document a sa couleur (Cours, TD, TP, Épreuves).
// "sombre" = true quand l'application est en mode sombre.
abstract class CouleursType {
  // Couleur franche (utilisée dans les barres de l'accueil)
  static Color barre(String type) {
    switch (type) {
      case 'Cours':
        return const Color(0xFF6366F1);
      case 'TD':
        return const Color(0xFF14B8A6);
      case 'TP':
        return const Color(0xFFF59E0B);
      default: // Épreuves
        return const Color(0xFFF43F5E);
    }
  }

  // Couleur de fond douce (pastilles, icônes)
  static Color fond(String type, bool sombre) {
    switch (type) {
      case 'Cours':
        return sombre ? const Color(0xFF2E3163) : const Color(0xFFEEF0FF);
      case 'TD':
        return sombre ? const Color(0xFF123D3F) : const Color(0xFFDFF6F2);
      case 'TP':
        return sombre ? const Color(0xFF3F3220) : const Color(0xFFFDEFD3);
      default:
        return sombre ? const Color(0xFF44202F) : const Color(0xFFFFE4E8);
    }
  }

  // Couleur du texte et des icônes sur ce fond
  static Color texte(String type, bool sombre) {
    switch (type) {
      case 'Cours':
        return sombre ? const Color(0xFFA5B4FC) : const Color(0xFF4338CA);
      case 'TD':
        return sombre ? const Color(0xFF2DD4BF) : const Color(0xFF0F766E);
      case 'TP':
        return sombre ? const Color(0xFFFBBF24) : const Color(0xFFB45309);
      default:
        return sombre ? const Color(0xFFFB7185) : const Color(0xFFBE123C);
    }
  }
}
