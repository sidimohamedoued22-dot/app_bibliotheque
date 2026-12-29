import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/etudiant.dart';

class AuthService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Étudiant actuellement connecté à Firebase.
  static User? get utilisateur => _auth.currentUser;

  // Créer un compte et enregistrer le profil dans Firestore.
  static Future<void> inscrire({
    required Etudiant etudiant,
    required String motDePasse,
  }) async {
    final resultat = await _auth.createUserWithEmailAndPassword(
      email: etudiant.email.trim(),
      password: motDePasse,
    );

    final compte = resultat.user!;

    try {
      await _db.collection('etudiants').doc(compte.uid).set(
        etudiant.toMap(),
      );
    } catch (e) {
      // Le profil n'a pas été enregistré : on annule la création du compte
      // pour que l'étudiant puisse recommencer avec le même e-mail.
      await compte.delete();
      rethrow;
    }
  }

  // Connexion avec e-mail et mot de passe.
  static Future<Etudiant> connecter({
    required String email,
    required String motDePasse,
  }) async {
    final resultat = await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: motDePasse,
    );

    final uid = resultat.user!.uid;

    final document = await _db.collection('etudiants').doc(uid).get();

    if (!document.exists || document.data() == null) {
      await _auth.signOut();
      throw Exception('Profil étudiant introuvable dans Firestore.');
    }

    return Etudiant.fromMap(document.data()!);
  }

  // Récupérer le profil de l'étudiant connecté.
  static Future<Etudiant?> chargerProfil() async {
    final utilisateur = _auth.currentUser;

    if (utilisateur == null) return null;

    final document =
        await _db.collection('etudiants').doc(utilisateur.uid).get();

    if (!document.exists || document.data() == null) {
      return null;
    }

    return Etudiant.fromMap(document.data()!);
  }

  // Enregistrer les modifications du profil dans Firestore.
  static Future<void> mettreAJourProfil(Etudiant etudiant) async {
    final compte = _auth.currentUser;

    if (compte == null) {
      throw Exception('Tu dois être connecté pour modifier ton profil.');
    }

    await _db
        .collection('etudiants')
        .doc(compte.uid)
        .set(etudiant.toMap())
        .timeout(const Duration(seconds: 10));
  }

  // Déconnexion.
  static Future<void> deconnecter() async {
    await _auth.signOut();
  }
}