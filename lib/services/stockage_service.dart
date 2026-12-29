import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/etudiant.dart';

// Garde une copie du profil sur le téléphone.
// Les documents sont enregistrés dans Firestore (voir DocumentService).
abstract class StockageService {
  static const String _cleEtudiant = 'etudiant';

  static Future<void> sauverEtudiant(Etudiant etudiant) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_cleEtudiant, jsonEncode(etudiant.toMap()));
  }

  static Future<void> supprimerEtudiant() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_cleEtudiant);
  }
}
