import 'package:flutter/material.dart';
import '../components/barre_app.dart';
import '../components/carte_document.dart';
import '../components/champ_recherche.dart';
import '../components/drawer_perso.dart';
import '../components/etat_vide.dart';
import '../components/fond_page.dart';
import '../data/donnees_exemples.dart';
import '../models/document.dart';
import '../utils/routeur.dart';
import '../utils/styles_texte.dart';

class PageRecherche extends StatefulWidget {
  const PageRecherche({super.key});

  @override
  State<PageRecherche> createState() => _PageRechercheState();
}

class _PageRechercheState extends State<PageRecherche> {
  // Le texte tapé
  String texte = '';

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;
    final String recherche = texte.trim().toLowerCase();

    // Les documents (de toutes les classes) dont le titre contient le texte
    final List<Document> resultats = DonneesExemples.documents
        .where((d) => d.titre.toLowerCase().contains(recherche))
        .toList();

    Widget contenu;
    if (recherche.isEmpty) {
      contenu = const EtatVide(
        icone: Icons.search,
        titre: "Tape un titre pour chercher",
        message: "Cours, TD, TP et épreuves de toutes les classes.",
      );
    } else if (resultats.isEmpty) {
      contenu = const EtatVide(
        icone: Icons.description_outlined,
        titre: "Aucun résultat",
        message: "Essaie un titre plus court ou un autre mot.",
      );
    } else {
      contenu = ListView.builder(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        // +1 pour la ligne "3 résultats" tout en haut
        itemCount: resultats.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                '${resultats.length} ${resultats.length > 1 ? 'résultats' : 'résultat'}',
                style: StylesTexte.texte.copyWith(
                  fontSize: 15,
                  color: s.onSurfaceVariant,
                ),
              ),
            );
          }
          return CarteDocument(document: resultats[index - 1], avecPastilles: true);
        },
      );
    }

    return Scaffold(
      drawer: const DrawerPerso(routeActuelle: Routeur.routeRecherche),
      appBar: barreApp(context, titre: "Recherche"),
      body: FondPage(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: ChampRecherche(
                indice: "Titre du document",
                onChanged: (valeur) {
                  setState(() {
                    texte = valeur;
                  });
                },
              ),
            ),
            Expanded(child: contenu),
          ],
        ),
      ),
    );
  }
}
