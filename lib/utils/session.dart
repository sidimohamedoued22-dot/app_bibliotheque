import '../models/etudiant.dart';

// Garde en mémoire l'étudiant connecté pendant que l'application tourne.
// null = personne n'est inscrit.
abstract class Session {
  static Etudiant? etudiant;
}
