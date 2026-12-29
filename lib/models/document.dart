// Un document (cours, TD, TP ou épreuve) partagé par un étudiant.
class Document {
  final String titre;
  final String lien;
  final String filiere;
  final String niveau;
  final String matiere;
  final String type; // Cours, TD, TP ou Épreuves
  final String? auteur; // email de l'étudiant qui l'a ajouté (null = document d'exemple)

  Document({
    required this.titre,
    required this.lien,
    required this.filiere,
    required this.niveau,
    required this.matiere,
    required this.type,
    this.auteur,
  });

  // Lien raccourci pour l'affichage : drive.google.com/…/intro
  String get lienCourt {
    final Uri? uri = Uri.tryParse(lien);
    if (uri == null || uri.host.isEmpty) return lien;
    final segments = uri.pathSegments.where((s) => s.isNotEmpty).toList();
    if (segments.isEmpty) return uri.host;
    return '${uri.host}/…/${segments.last}';
  }

  // Lien prêt à être ouvert (on ajoute https:// s'il manque)
  String get urlOuvrable {
    final String l = lien.trim();
    if (l.startsWith('http://') || l.startsWith('https://')) return l;
    return 'https://$l';
  }

  // Le même document, mais avec un autre auteur.
  // Sert quand l'étudiant change son email : ses documents le suivent.
  Document avecAuteur(String nouvelAuteur) {
    return Document(
      titre: titre,
      lien: lien,
      filiere: filiere,
      niveau: niveau,
      matiere: matiere,
      type: type,
      auteur: nouvelAuteur,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'titre': titre,
      'lien': lien,
      'filiere': filiere,
      'niveau': niveau,
      'matiere': matiere,
      'type': type,
      'auteur': auteur,
    };
  }

  static Document fromMap(Map<String, dynamic> m) {
    return Document(
      titre: m['titre'],
      lien: m['lien'],
      filiere: m['filiere'],
      niveau: m['niveau'],
      matiere: m['matiere'],
      type: m['type'],
      auteur: m['auteur'],
    );
  }
}
