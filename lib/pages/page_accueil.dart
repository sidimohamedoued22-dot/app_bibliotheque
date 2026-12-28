import 'package:flutter/material.dart';
import '../components/bouton_theme.dart';
import '../components/champ_recherche.dart';
import '../components/dialogue_classe.dart';
import '../components/drawer_perso.dart';
import '../components/etat_vide.dart';
import '../data/donnees_exemples.dart';
import '../models/document.dart';
import '../utils/couleurs_type.dart';
import '../utils/routeur.dart';
import '../utils/session.dart';
import '../utils/styles_texte.dart';

class PageAccueil extends StatefulWidget {
  const PageAccueil({super.key});

  @override
  State<PageAccueil> createState() => _PageAccueilState();
}

class _PageAccueilState extends State<PageAccueil> {
  // La classe qu'on regarde (au début : celle de l'étudiant)
  late String filiere;
  late String niveau;

  @override
  void initState() {
    super.initState();
    final etudiant = Session.etudiant;
    filiere = etudiant?.filiere ?? DonneesExemples.filieres.first;
    niveau = etudiant?.niveau ?? DonneesExemples.niveaux.first;
  }

  // La petite barre de couleurs sous une matière :
  // un morceau par type, proportionnel au nombre de documents
  Widget _barreTypes(BuildContext context, List<Document> docs) {
    final List<Widget> morceaux = [];

    for (final type in DonneesExemples.types) {
      final int nombre = docs.where((d) => d.type == type).length;
      if (nombre > 0) {
        morceaux.add(
          Expanded(
            flex: nombre,
            child: Container(
              height: 6,
              margin: const EdgeInsets.only(right: 3),
              decoration: BoxDecoration(
                color: CouleursType.barre(type),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
        );
      }
    }

    // Aucun document : barre grise
    if (morceaux.isEmpty) {
      return Container(
        height: 6,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.outline,
          borderRadius: BorderRadius.circular(3),
        ),
      );
    }

    return Row(children: morceaux);
  }

  // La carte d'une matière
  Widget _carteMatiere(BuildContext context, Map<String, dynamic> matiere, int index) {
    final s = Theme.of(context).colorScheme;
    final bool sombre = Theme.of(context).brightness == Brightness.dark;
    final String nom = matiere['nom'];

    // On réutilise les 4 couleurs des types, une après l'autre
    final String typeCouleur = DonneesExemples.types[index % 4];

    final List<Document> docs = DonneesExemples.documents
        .where((d) => d.filiere == filiere && d.niveau == niveau && d.matiere == nom)
        .toList();

    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: s.surface,
      surfaceTintColor: Colors.transparent,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: s.outline),
      ),
      child: InkWell(
        onTap: () {
          Navigator.pushNamed(
            context,
            Routeur.routeDocuments,
            arguments: {'filiere': filiere, 'niveau': niveau, 'matiere': nom},
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: CouleursType.fond(typeCouleur, sombre),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  matiere['icone'],
                  size: 22,
                  color: CouleursType.texte(typeCouleur, sombre),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                nom,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: StylesTexte.titreCarte,
              ),
              const SizedBox(height: 2),
              Text(
                '${docs.length} ${docs.length > 1 ? 'documents' : 'document'}',
                style: StylesTexte.detail.copyWith(color: s.onSurfaceVariant),
              ),
              const Spacer(),
              _barreTypes(context, docs),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;
    final String prenom = Session.etudiant?.prenom ?? '';

    // Les matières de la classe affichée
    final List<Map<String, dynamic>> matieres = DonneesExemples.matieres
        .where((m) => m['filiere'] == filiere && m['niveau'] == niveau)
        .toList();

    return Scaffold(
      drawer: const DrawerPerso(routeActuelle: Routeur.routeAccueil),
      appBar: AppBar(
        title: const Text("Accueil"),
        actions: const [BoutonTheme()],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text("Bonjour $prenom", style: StylesTexte.titreEcran),
          const SizedBox(height: 14),

          // La pastille de la classe : un clic ouvre le choix d'une autre classe
          Align(
            alignment: Alignment.centerLeft,
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () async {
                final choix = await choisirClasse(
                  context,
                  titre: "Voir une autre classe",
                  filiere: filiere,
                  niveau: niveau,
                );
                if (choix != null) {
                  setState(() {
                    filiere = choix['filiere']!;
                    niveau = choix['niveau']!;
                  });
                }
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: s.primaryContainer,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '$filiere · $niveau',
                      style: StylesTexte.texte.copyWith(
                        fontWeight: FontWeight.w600,
                        color: s.onPrimaryContainer,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Icon(Icons.keyboard_arrow_down, size: 20, color: s.onPrimaryContainer),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Un clic sur la barre de recherche ouvre la page Recherche
          ChampRecherche(
            indice: "Rechercher un document",
            lectureSeule: true,
            onTap: () => Navigator.pushNamed(context, Routeur.routeRecherche),
          ),
          const SizedBox(height: 20),

          if (matieres.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 40),
              child: EtatVide(
                icone: Icons.menu_book_outlined,
                titre: "Aucune matière",
                message: "Il n'y a pas encore de matière pour cette classe.",
              ),
            )
          else
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: matieres.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                mainAxisExtent: 160,
              ),
              itemBuilder: (context, index) {
                return _carteMatiere(context, matieres[index], index);
              },
            ),
        ],
      ),
    );
  }
}
