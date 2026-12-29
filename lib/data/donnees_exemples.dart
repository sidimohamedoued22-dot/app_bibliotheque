import 'package:flutter/material.dart';
import '../models/document.dart';

// Les données de l'école (filières, niveaux, matières) et quelques
// documents d'exemple. Plus tard, les documents viendront d'une API.
abstract class DonneesExemples {
  // ---------------------------------------------------------------
  // FILIÈRES ET NIVEAUX
  // ---------------------------------------------------------------
  static const String _telecoms = 'Télécoms et Services';
  static const String _ia = 'Intelligence Artificielle';
  static const String _affaires = "Ingénieur d'Affaires";

  static const String _n1 = 'INGC 1';
  static const String _n2 = 'INGC 2';
  static const String _n3 = 'INGC 3';

  static const List<String> filieres = [_telecoms, _ia, _affaires];
  static const List<String> niveaux = [_n1, _n2, _n3];
  static const List<String> types = ['Cours', 'TD', 'TP', 'Épreuves'];

  // Avant : L2 -> "Licence 2". Maintenant le niveau s'écrit déjà en entier.
  static String nomNiveau(String niveau) => niveau;

  // Version courte de la filière (pour les pastilles de la recherche)
  static const Map<String, String> _abreviations = {
    _telecoms: 'TS',
    _ia: 'IA',
    _affaires: 'Affaires',
  };

  static String abregerFiliere(String filiere) =>
      _abreviations[filiere] ?? filiere;

  // ---------------------------------------------------------------
  // MATIÈRES (copiées de la fiche INGC, sans les unités ni les semestres)
  // ---------------------------------------------------------------

  // Matières utilisées aussi dans les documents d'exemple
  static const String _maths = "Mathématiques pour l'ingénieur";
  static const String _algo = 'Algorithmique et structure de données avancées';
  static const String _sysExp = "Systèmes d'exploitation et études des hyperviseurs";
  static const String _bdd = 'Base de données';
  static const String _reseauxInfo = 'Initiation aux réseaux informatiques';
  static const String _anglais1 = 'Anglais I';
  static const String _mobile = 'Développement Applications Mobile';
  static const String _basesIA = "Bases de l'IA";
  static const String _apprSup = 'Apprentissage supervisé';
  static const String _strategies = 'Stratégies de vente';
  static const String _gestionProjet = 'Gestion de projet';
  static const String _cinqG = 'Réseaux mobiles 5G';

  // INGC 1 : les mêmes matières pour les 3 filières
  static const List<String> _matieresIngc1 = [
    _maths,
    'Probabilités et statistiques',
    'Électronique analogique',
    'Électronique numérique',
    _algo,
    _sysExp,
    'Langage de modélisation',
    _bdd,
    _reseauxInfo,
    'Initiation aux réseaux télécoms',
    "Techniques d'expression et de communication",
    _anglais1,
    'Théorie et traitement du signal',
    "Analyse numérique et méthodes d'optimisation",
    'Architecture des calculateurs',
    'Pratique des microprocesseurs',
    'Routing concepts and protocols',
    'Administration des systèmes',
    'Programmation orientée objet',
    'Développement Web',
    'ART et trafic',
    'Transmission numérique',
    'ToIP et services',
    'Anglais II',
    'Environnement technologique et société',
  ];

  // INGC 2 : une partie commune aux 3 filières...
  static const List<String> _matieresIngc2Commun = [
    "Files d'attente et recherche opérationnelle",
    'Systèmes embarqués et IoT',
    _mobile,
    'Programmation parallèle',
    'LAN Switching and accessing the WAN',
    'Réseaux mobiles 3G, 4G & 5G',
    'Bases du Big data',
    _basesIA,
    'Droit des affaires',
    'Développement personnel et Leadership',
    'Anglais III',
  ];

  // ... et une partie propre à chaque filière
  static const Map<String, List<String>> _matieresIngc2Specifiques = {
    _telecoms: [
      'Ingénierie commutation & qualité',
      'Communication optique',
      'IP Multimedia Subsystem (IMS)',
      'Développement de services dans les réseaux mobiles',
      'MPLS',
      'Réseaux de collecte de nouvelle génération (Mobile Backhauling)',
      'Technologies xDSL, FTTx, PON, GPON',
      'Ingénierie des réseaux optiques',
      'Virtualisation des serveurs',
      'Virtualisation des réseaux',
      'Cloud computing',
      _cinqG,
      'Services réseaux avancés',
      'Anglais IV',
      'Éthique et déontologie',
    ],
    _ia: [
      'Bases de données réparties',
      'Ingénierie des connaissances',
      _apprSup,
      'Apprentissage non supervisé',
      'Apprentissage semi supervisé',
      'Plateformes Big Data',
      'Bases de données NoSQL',
      'Bases des systèmes distribués',
      'Cloud et virtualisation',
      'Bases de données multidimensionnelles',
      'Analyse et reporting',
      _cinqG,
      'Anglais IV',
      'Éthique et déontologie',
    ],
    _affaires: [
      _strategies,
      "Comptabilité d'entreprise",
      _gestionProjet,
      "Big data et IA pour l'inclusion financière",
    ],
  };

  // INGC 3 : propre à chaque filière
  static const Map<String, List<String>> _matieresIngc3 = {
    _telecoms: [
      'SDR (Self Defined Radio) et applications',
      'Gestion et réglementation du spectre',
      'Accès universel télécoms',
      'VSAT et HAPS',
      'Administration et supervision du Cloud',
      'Ingénierie et planification des réseaux',
      'QoS radio mobile et optimisation',
      'Données semi structurées',
      "Développement d'API",
      'Sécurité des services',
      'Anglais V',
      _gestionProjet,
      'Réglementation des services télécoms',
    ],
    _ia: [
      'Big Data analytics',
      'Visualisation et protection des données',
      'Deep learning',
      'Traitement Automatique du Langage',
      'Ingénierie et planification des réseaux',
      "Applications de l'IA aux réseaux télécoms",
      'Veille technologique',
      'Applications industrielles du Big Data',
      'Entreprenariat et innovation',
      'Anglais V',
      _gestionProjet,
      'Droit des Tics',
    ],
    _affaires: [
      'Marketing des services financiers digitaux',
      'Digitalisation des chaînes de valeurs',
      'Services Financiers Numériques',
      'Réglementation des services financiers digitaux',
      _cinqG,
      'Technologies des blockchains',
      'Finance digitale',
      'Management de programmes et portefeuilles',
      'Gestion financière',
      'Anglais V',
      'Entreprenariat',
      'Management des Hommes',
    ],
  };

  // Chaque matière reçoit une icône d'après un mot de son nom.
  // On teste les mots dans l'ordre : le premier trouvé gagne.
  static const Map<String, IconData> _icones = {
    'anglais': Icons.chat_bubble_outline,
    "l'ia": Icons.psychology_outlined,
    'apprentissage': Icons.psychology_outlined,
    'deep learning': Icons.psychology_outlined,
    'traitement automatique': Icons.psychology_outlined,
    'réseau': Icons.account_tree_outlined,
    'routing': Icons.account_tree_outlined,
    'lan switching': Icons.account_tree_outlined,
    'mpls': Icons.account_tree_outlined,
    'cloud': Icons.cloud_outlined,
    'virtualisation': Icons.cloud_outlined,
    'sécurité': Icons.security,
    'big data': Icons.storage_outlined,
    'données': Icons.storage_outlined,
    'nosql': Icons.storage_outlined,
    'électronique': Icons.memory,
    'microprocesseur': Icons.memory,
    'calculateurs': Icons.memory,
    'embarqués': Icons.memory,
    'système': Icons.desktop_windows_outlined,
    'signal': Icons.cell_tower,
    'transmission': Icons.cell_tower,
    'radio': Icons.cell_tower,
    'spectre': Icons.cell_tower,
    'optique': Icons.cell_tower,
    'xdsl': Icons.cell_tower,
    'vsat': Icons.cell_tower,
    'commutation': Icons.cell_tower,
    'toip': Icons.cell_tower,
    'trafic': Icons.cell_tower,
    'qos': Icons.cell_tower,
    'multimedia': Icons.cell_tower,
    'télécoms': Icons.cell_tower,
    'comptabilité': Icons.calculate_outlined,
    'financ': Icons.calculate_outlined,
    'droit': Icons.gavel_outlined,
    'réglementation': Icons.gavel_outlined,
    'éthique': Icons.gavel_outlined,
    'gestion': Icons.trending_up,
    'management': Icons.trending_up,
    'stratégie': Icons.trending_up,
    'vente': Icons.trending_up,
    'marketing': Icons.trending_up,
    'entreprenariat': Icons.trending_up,
    'leadership': Icons.trending_up,
    'mathématiques': Icons.functions,
    'probabilités': Icons.functions,
    'analyse': Icons.functions,
    'optimisation': Icons.functions,
    'recherche opérationnelle': Icons.functions,
    'algorithm': Icons.code,
    'programmation': Icons.code,
    'développement': Icons.code,
  };

  static IconData _icone(String nom) {
    final String minuscules = nom.toLowerCase();
    for (final entree in _icones.entries) {
      if (minuscules.contains(entree.key)) {
        return entree.value;
      }
    }
    return Icons.menu_book_outlined; // icône par défaut
  }

  // La liste finale des matières : une Map par matière
  // {filiere, niveau, nom, icone}. Les pages n'ont pas changé.
  static final List<Map<String, dynamic>> matieres = _construireMatieres();

  static List<Map<String, dynamic>> _construireMatieres() {
    final List<Map<String, dynamic>> liste = [];

    // Petite fonction qui ajoute des matières à la liste
    void ajouter(String filiere, String niveau, List<String> noms) {
      for (final nom in noms) {
        liste.add({
          'filiere': filiere,
          'niveau': niveau,
          'nom': nom,
          'icone': _icone(nom),
        });
      }
    }

    for (final filiere in filieres) {
      ajouter(filiere, _n1, _matieresIngc1);
      // Les 3 petits points "..." recopient tous les éléments d'une liste
      ajouter(filiere, _n2, [
        ..._matieresIngc2Commun,
        ..._matieresIngc2Specifiques[filiere]!,
      ]);
      ajouter(filiere, _n3, _matieresIngc3[filiere]!);
    }
    return liste;
  }

  // ---------------------------------------------------------------
  // DOCUMENTS D'EXEMPLE
  // ---------------------------------------------------------------

  // Fabrique une Map de document (même forme que ce que donnera l'API)
  static Map<String, dynamic> _doc(
    String titre,
    String lien,
    String filiere,
    String niveau,
    String matiere,
    String type,
  ) {
    return {
      'titre': titre,
      'lien': 'https://drive.google.com/d/$lien',
      'filiere': filiere,
      'niveau': niveau,
      'matiere': matiere,
      'type': type,
    };
  }

  static final List<Map<String, dynamic>> _donneesDocuments = [
    // Télécoms et Services - INGC 1
    _doc('Introduction aux algorithmes', 'intro', _telecoms, _n1, _algo, 'Cours'),
    _doc('Les tableaux et les boucles', 'tableaux', _telecoms, _n1, _algo, 'Cours'),
    _doc('La récursivité', 'recursion', _telecoms, _n1, _algo, 'Cours'),
    _doc('Tris et complexité', 'tris', _telecoms, _n1, _algo, 'Cours'),
    _doc('Piles, files et listes', 'listes', _telecoms, _n1, _algo, 'Cours'),
    _doc('TD 1 : Boucles et conditions', 'td1', _telecoms, _n1, _algo, 'TD'),
    _doc('TD 2 : La récursivité', 'td2', _telecoms, _n1, _algo, 'TD'),
    _doc('TP 1 : Les tris', 'tp1', _telecoms, _n1, _algo, 'TP'),
    _doc('Examen 2024 : Algorithmique', 'exam-algo', _telecoms, _n1, _algo, 'Épreuves'),
    _doc('Le modèle relationnel', 'relationnel', _telecoms, _n1, _bdd, 'Cours'),
    _doc('TD SQL : Les jointures', 'td-sql', _telecoms, _n1, _bdd, 'TD'),
    _doc('Examen 2025 : Bases de données', 'exam-bdd', _telecoms, _n1, _bdd, 'Épreuves'),
    _doc('Le modèle OSI', 'osi', _telecoms, _n1, _reseauxInfo, 'Cours'),
    _doc('TP : Configurer un réseau', 'tp-reseau', _telecoms, _n1, _reseauxInfo, 'TP'),
    _doc('Examen 2025 : Réseaux', 'exam', _telecoms, _n1, _reseauxInfo, 'Épreuves'),
    _doc('Suites et séries', 'suites', _telecoms, _n1, _maths, 'Cours'),
    _doc("Préparation à l'examen", 'prepa', _telecoms, _n1, _maths, 'TD'),
    _doc('TD : Limites et continuité', 'td-limites', _telecoms, _n1, _maths, 'TD'),
    _doc("Introduction aux systèmes d'exploitation", 'systemes', _telecoms, _n1, _sysExp, 'Cours'),
    // Télécoms et Services - INGC 2
    _doc('Introduction à Flutter', 'flutter', _telecoms, _n2, _mobile, 'Cours'),
    _doc('TP 1 : Premières pages Flutter', 'flutter-tp1', _telecoms, _n2, _mobile, 'TP'),
    _doc('Les bases de la 5G', '5g', _telecoms, _n2, _cinqG, 'Cours'),
    // Intelligence Artificielle - INGC 2
    _doc("Introduction à l'intelligence artificielle", 'ia-intro', _ia, _n2, _basesIA, 'Cours'),
    _doc('TP : Un premier modèle de classification', 'ia-tp1', _ia, _n2, _basesIA, 'TP'),
    _doc('Régression et classification', 'apprentissage', _ia, _n2, _apprSup, 'Cours'),
    // Ingénieur d'Affaires - INGC 2
    _doc('Les techniques de vente', 'ventes', _affaires, _n2, _strategies, 'Cours'),
    _doc('Introduction à la gestion de projet', 'gp', _affaires, _n2, _gestionProjet, 'Cours'),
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
