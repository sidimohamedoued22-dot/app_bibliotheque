import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Les styles de texte du design : Poppins pour les titres, Inter pour le reste.
// Aucune couleur ici : le texte prend la couleur du thème (clair ou sombre).
abstract class StylesTexte {
  static TextStyle get titreEcran =>
      GoogleFonts.poppins(fontSize: 25, fontWeight: FontWeight.w700);

  static TextStyle get titreSection =>
      GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600);

  static TextStyle get titreCarte =>
      GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w600);

  static TextStyle get texte => GoogleFonts.inter(fontSize: 14);

  static TextStyle get detail => GoogleFonts.inter(fontSize: 12);
}
