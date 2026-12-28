// L'étudiant inscrit sur l'application.
class Etudiant {
  final String prenom;
  final String nom;
  final String email;
  final String filiere;
  final String niveau;

  Etudiant({
    required this.prenom,
    required this.nom,
    required this.email,
    required this.filiere,
    required this.niveau,
  });

  String get nomComplet => '$prenom $nom';

  String get initiales {
    final String p = prenom.isNotEmpty ? prenom[0] : '';
    final String n = nom.isNotEmpty ? nom[0] : '';
    return (p + n).toUpperCase();
  }

  // Exemple : Informatique · L2
  String get classe => '$filiere · $niveau';

  // Crée un nouvel étudiant avec une autre classe
  Etudiant avecClasse(String nouvelleFiliere, String nouveauNiveau) {
    return Etudiant(
      prenom: prenom,
      nom: nom,
      email: email,
      filiere: nouvelleFiliere,
      niveau: nouveauNiveau,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'prenom': prenom,
      'nom': nom,
      'email': email,
      'filiere': filiere,
      'niveau': niveau,
    };
  }

  static Etudiant fromMap(Map<String, dynamic> m) {
    return Etudiant(
      prenom: m['prenom'],
      nom: m['nom'],
      email: m['email'],
      filiere: m['filiere'],
      niveau: m['niveau'],
    );
  }
}
