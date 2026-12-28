import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/donnees_exemples.dart';
import '../models/document.dart';
import '../models/etudiant.dart';
import '../utils/session.dart';

// Enregistre le profil et les documents ajoutés sur le téléphone,
// pour les retrouver quand on rouvre l'application.
abstract class StockageService {
  static const String _cleEtudiant = 'etudiant';
  static const String _cleDocuments = 'documents_ajoutes';

  // Appelée au démarrage : relit ce qui a été enregistré
  static Future<void> charger() async {
    final prefs = await SharedPreferences.getInstance();

    final String? texteEtudiant = prefs.getString(_cleEtudiant);
    if (texteEtudiant != null) {
      Session.etudiant = Etudiant.fromMap(jsonDecode(texteEtudiant));
    }

    final List<String>? textesDocuments = prefs.getStringList(_cleDocuments);
    if (textesDocuments != null) {
      for (final texte in textesDocuments) {
        DonneesExemples.documents.add(Document.fromMap(jsonDecode(texte)));
      }
    }
  }

  static Future<void> sauverEtudiant(Etudiant etudiant) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_cleEtudiant, jsonEncode(etudiant.toMap()));
  }

  static Future<void> supprimerEtudiant() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_cleEtudiant);
  }

  // Enregistre seulement les documents ajoutés par des étudiants
  static Future<void> sauverDocuments() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> textes = [];
    for (final d in DonneesExemples.documents) {
      if (d.auteur != null) {
        textes.add(jsonEncode(d.toMap()));
      }
    }
    await prefs.setStringList(_cleDocuments, textes);
  }
}
