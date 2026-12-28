import 'package:flutter/material.dart';
import '../models/document.dart';

// Données fictives pour avoir quelque chose à afficher.
// Plus tard, elles viendront d'une API.
abstract class DonneesExemples {
  static const List<String> filieres = ['Informatique', 'Gestion'];
  static const List<String> niveaux = ['L1', 'L2', 'L3'];
  static const List<String> types = ['Cours', 'TD', 'TP', 'Épreuves'];

  static const Map<String, String> _nomsNiveaux = {
    'L1': 'Licence 1',
    'L2': 'Licence 2',
    'L3': 'Licence 3',
  };

  static const Map<String, String> _abreviations = {
    'Informatique': 'Info',
  };

  // L2 -> Licence 2
  static String nomNiveau(String niveau) => _nomsNiveaux[niveau] ?? niveau;

  // Informatique -> Info
  static String abregerFiliere(String filiere) =>
      _abreviations[filiere] ?? filiere;

  static final List<Map<String, dynamic>> matieres = [
    // Informatique L1
    {'filiere': 'Informatique', 'niveau': 'L1', 'nom': 'Algorithmique', 'icone': Icons.code},
    {'filiere': 'Informatique', 'niveau': 'L1', 'nom': 'Mathématiques', 'icone': Icons.functions},
    {'filiere': 'Informatique', 'niveau': 'L1', 'nom': 'Java', 'icone': Icons.coffee_outlined},
    // Informatique L2
    {'filiere': 'Informatique', 'niveau': 'L2', 'nom': 'Algorithmique', 'icone': Icons.code},
    {'filiere': 'Informatique', 'niveau': 'L2', 'nom': 'Bases de données', 'icone': Icons.storage_outlined},
    {'filiere': 'Informatique', 'niveau': 'L2', 'nom': 'Réseaux', 'icone': Icons.account_tree_outlined},
    {'filiere': 'Informatique', 'niveau': 'L2', 'nom': 'Analyse', 'icone': Icons.functions},
    {'filiere': 'Informatique', 'niveau': 'L2', 'nom': 'Systèmes', 'icone': Icons.desktop_windows_outlined},
    {'filiere': 'Informatique', 'niveau': 'L2', 'nom': 'Anglais', 'icone': Icons.chat_bubble_outline},
    // Informatique L3
    {'filiere': 'Informatique', 'niveau': 'L3', 'nom': 'Génie logiciel', 'icone': Icons.build_outlined},
    {'filiere': 'Informatique', 'niveau': 'L3', 'nom': 'Intelligence artificielle', 'icone': Icons.psychology_outlined},
    {'filiere': 'Informatique', 'niveau': 'L3', 'nom': 'Sécurité', 'icone': Icons.security},
    // Gestion L1
    {'filiere': 'Gestion', 'niveau': 'L1', 'nom': 'Comptabilité', 'icone': Icons.calculate_outlined},
    {'filiere': 'Gestion', 'niveau': 'L1', 'nom': 'Économie', 'icone': Icons.trending_up},
    {'filiere': 'Gestion', 'niveau': 'L1', 'nom': 'Marketing', 'icone': Icons.campaign_outlined},
  ];

  static final List<Map<String, dynamic>> _donneesDocuments = [
    // Informatique L2 - Algorithmique
    {'titre': 'Introduction aux algorithmes', 'lien': 'https://drive.google.com/d/intro', 'filiere': 'Informatique', 'niveau': 'L2', 'matiere': 'Algorithmique', 'type': 'Cours'},
    {'titre': 'Les tableaux et les boucles', 'lien': 'https://drive.google.com/d/tableaux', 'filiere': 'Informatique', 'niveau': 'L2', 'matiere': 'Algorithmique', 'type': 'Cours'},
    {'titre': 'La récursivité', 'lien': 'https://drive.google.com/d/recursion', 'filiere': 'Informatique', 'niveau': 'L2', 'matiere': 'Algorithmique', 'type': 'Cours'},
    {'titre': 'Tris et complexité', 'lien': 'https://drive.google.com/d/tris', 'filiere': 'Informatique', 'niveau': 'L2', 'matiere': 'Algorithmique', 'type': 'Cours'},
    {'titre': 'Piles, files et listes', 'lien': 'https://drive.google.com/d/listes', 'filiere': 'Informatique', 'niveau': 'L2', 'matiere': 'Algorithmique', 'type': 'Cours'},
    {'titre': 'TD 1 : Boucles et conditions', 'lien': 'https://drive.google.com/d/td1', 'filiere': 'Informatique', 'niveau': 'L2', 'matiere': 'Algorithmique', 'type': 'TD'},
    {'titre': 'TD 2 : La récursivité', 'lien': 'https://drive.google.com/d/td2', 'filiere': 'Informatique', 'niveau': 'L2', 'matiere': 'Algorithmique', 'type': 'TD'},
    {'titre': 'TP 1 : Les tris', 'lien': 'https://drive.google.com/d/tp1', 'filiere': 'Informatique', 'niveau': 'L2', 'matiere': 'Algorithmique', 'type': 'TP'},
    {'titre': 'Examen 2024 : Algorithmique', 'lien': 'https://drive.google.com/d/exam-algo', 'filiere': 'Informatique', 'niveau': 'L2', 'matiere': 'Algorithmique', 'type': 'Épreuves'},
    // Informatique L2 - Bases de données
    {'titre': 'Le modèle relationnel', 'lien': 'https://drive.google.com/d/relationnel', 'filiere': 'Informatique', 'niveau': 'L2', 'matiere': 'Bases de données', 'type': 'Cours'},
    {'titre': 'TD SQL : Les jointures', 'lien': 'https://drive.google.com/d/td-sql', 'filiere': 'Informatique', 'niveau': 'L2', 'matiere': 'Bases de données', 'type': 'TD'},
    {'titre': 'Examen 2025 : Bases de données', 'lien': 'https://drive.google.com/d/exam-bdd', 'filiere': 'Informatique', 'niveau': 'L2', 'matiere': 'Bases de données', 'type': 'Épreuves'},
    // Informatique L2 - Réseaux
    {'titre': 'Le modèle OSI', 'lien': 'https://drive.google.com/d/osi', 'filiere': 'Informatique', 'niveau': 'L2', 'matiere': 'Réseaux', 'type': 'Cours'},
    {'titre': "TP : Configurer un réseau", 'lien': 'https://drive.google.com/d/tp-reseau', 'filiere': 'Informatique', 'niveau': 'L2', 'matiere': 'Réseaux', 'type': 'TP'},
    {'titre': 'Examen 2025 : Réseaux', 'lien': 'https://drive.google.com/d/exam', 'filiere': 'Informatique', 'niveau': 'L2', 'matiere': 'Réseaux', 'type': 'Épreuves'},
    // Informatique L2 - Analyse
    {'titre': 'Suites et séries', 'lien': 'https://drive.google.com/d/suites', 'filiere': 'Informatique', 'niveau': 'L2', 'matiere': 'Analyse', 'type': 'Cours'},
    {'titre': "Préparation à l'examen", 'lien': 'https://drive.google.com/d/prepa', 'filiere': 'Informatique', 'niveau': 'L2', 'matiere': 'Analyse', 'type': 'TD'},
    {'titre': 'TD : Limites et continuité', 'lien': 'https://drive.google.com/d/td-limites', 'filiere': 'Informatique', 'niveau': 'L2', 'matiere': 'Analyse', 'type': 'TD'},
    // Informatique L2 - Systèmes
    {'titre': "Introduction aux systèmes d'exploitation", 'lien': 'https://drive.google.com/d/systemes', 'filiere': 'Informatique', 'niveau': 'L2', 'matiere': 'Systèmes', 'type': 'Cours'},
    // Informatique L1
    {'titre': "Introduction à l'algorithmique", 'lien': 'https://drive.google.com/d/algo-l1', 'filiere': 'Informatique', 'niveau': 'L1', 'matiere': 'Algorithmique', 'type': 'Cours'},
    {'titre': 'Java : les bases', 'lien': 'https://drive.google.com/d/java', 'filiere': 'Informatique', 'niveau': 'L1', 'matiere': 'Java', 'type': 'Cours'},
    {'titre': 'TP 1 : Premières classes', 'lien': 'https://drive.google.com/d/java-tp1', 'filiere': 'Informatique', 'niveau': 'L1', 'matiere': 'Java', 'type': 'TP'},
    // Gestion L1
    {'titre': 'Comptabilité générale', 'lien': 'https://drive.google.com/d/compta', 'filiere': 'Gestion', 'niveau': 'L1', 'matiere': 'Comptabilité', 'type': 'Cours'},
    {'titre': 'Micro-économie', 'lien': 'https://drive.google.com/d/eco', 'filiere': 'Gestion', 'niveau': 'L1', 'matiere': 'Économie', 'type': 'Cours'},
  ];

  // La liste des documents sous forme d'objets Document.
  // C'est à cette liste qu'on ajoute les documents de l'étudiant.
  static final List<Document> documents = _construireDocuments();

  static List<Document> _construireDocuments() {
    final List<Document> liste = [];
    for (final m in _donneesDocuments) {
      liste.add(Document.fromMap(m));
    }
    return liste;
  }
}
