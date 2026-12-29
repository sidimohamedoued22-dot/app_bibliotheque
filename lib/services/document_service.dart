import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/document.dart';

abstract class DocumentService {
  static final FirebaseFirestore _db = FirebaseFirestore.instance;
  static final FirebaseAuth _auth = FirebaseAuth.instance;

  // Collection des documents partagés.
  static CollectionReference<Map<String, dynamic>> get _documents =>
      _db.collection('documents');

  // Récupérer les documents en temps réel.
  static Stream<List<Document>> ecouterDocuments() {
    return _documents.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();

        return Document(
          id: doc.id,
          titre: data['titre'] ?? '',
          lien: data['lien'] ?? '',
          filiere: data['filiere'] ?? '',
          niveau: data['niveau'] ?? '',
          matiere: data['matiere'] ?? '',
          type: data['type'] ?? '',
          auteur: data['auteur'],
          dateAjout: data['dateAjout'] is Timestamp
              ? (data['dateAjout'] as Timestamp).toDate()
              : null,
        );
      }).toList();
    });
  }

  // Ajouter un document dans Firestore.
  static Future<void> ajouterDocument(Document document) async {
    final utilisateur = _auth.currentUser;

    if (utilisateur == null) {
      throw Exception('Tu dois être connecté pour ajouter un document.');
    }

    await _documents.add({
      'titre': document.titre,
      'lien': document.lien,
      'filiere': document.filiere,
      'niveau': document.niveau,
      'matiere': document.matiere,
      'type': document.type,
      'auteur': utilisateur.uid,
      'dateAjout': FieldValue.serverTimestamp(),
    });
  }

  // Supprimer un document dont l'étudiant est l'auteur.
  static Future<void> supprimerDocument(Document document) async {
    final utilisateur = _auth.currentUser;

    if (utilisateur == null) {
      throw Exception('Tu dois être connecté pour supprimer un document.');
    }

    if (document.id == null) {
      throw Exception('Ce document ne possède pas d’identifiant Firestore.');
    }

    if (document.auteur != utilisateur.uid) {
      throw Exception('Tu ne peux supprimer que tes propres documents.');
    }

    await _documents.doc(document.id).delete();
  }
}