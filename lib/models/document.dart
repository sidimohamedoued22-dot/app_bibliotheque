// Un document (cours, TD, TP ou épreuve) partagé par un étudiant.
class Document {
  // Identifiant du document dans Firestore.
  final String? id;

  final String titre;
  final String lien;
  final String filiere;
  final String niveau;
  final String matiere;
  final String type;

  // UID Firebase de l'étudiant pour les nouveaux documents.
  // Les anciens documents peuvent encore utiliser un email.
  final String? auteur;

  // Date d'ajout du document.
  final DateTime? dateAjout;

  Document({
    this.id,
    required this.titre,
    required this.lien,
    required this.filiere,
    required this.niveau,
    required this.matiere,
    required this.type,
    this.auteur,
    this.dateAjout,
  });

  // Lien raccourci pour l'affichage.
  String get lienCourt {
    final Uri? uri = Uri.tryParse(lien);

    if (uri == null || uri.host.isEmpty) return lien;

    final segments = uri.pathSegments
        .where((s) => s.isNotEmpty)
        .toList();

    if (segments.isEmpty) return uri.host;

    return '${uri.host}/…/${segments.last}';
  }

  // Lien prêt à être ouvert.
  String get urlOuvrable {
    final String l = lien.trim();

    if (l.startsWith('http://') || l.startsWith('https://')) {
      return l;
    }

    return 'https://$l';
  }

  // Retourne le document avec un autre auteur.
  Document avecAuteur(String nouvelAuteur) {
    return Document(
      id: id,
      titre: titre,
      lien: lien,
      filiere: filiere,
      niveau: niveau,
      matiere: matiere,
      type: type,
      auteur: nouvelAuteur,
      dateAjout: dateAjout,
    );
  }

  // Convertit le document en Map.
  Map<String, dynamic> toMap() {
    return {
      'titre': titre,
      'lien': lien,
      'filiere': filiere,
      'niveau': niveau,
      'matiere': matiere,
      'type': type,
      'auteur': auteur,
      'dateAjout': dateAjout?.toIso8601String(),
    };
  }

  // Reconstruit un document depuis une Map.
  static Document fromMap(Map<String, dynamic> m) {
    return Document(
      id: m['id'],
      titre: m['titre'],
      lien: m['lien'],
      filiere: m['filiere'],
      niveau: m['niveau'],
      matiere: m['matiere'],
      type: m['type'],
      auteur: m['auteur'],
      dateAjout: m['dateAjout'] == null
          ? null
          : DateTime.tryParse(m['dateAjout'].toString()),
    );
  }
}