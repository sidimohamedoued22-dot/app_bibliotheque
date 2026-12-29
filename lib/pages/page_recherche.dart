
import 'package:flutter/material.dart';

import '../components/barre_app.dart';
import '../components/carte_document.dart';
import '../components/champ_recherche.dart';
import '../components/drawer_perso.dart';
import '../components/etat_vide.dart';
import '../components/fond_page.dart';
import '../models/document.dart';
import '../services/document_service.dart';
import '../utils/routeur.dart';
import '../utils/styles_texte.dart';

class PageRecherche extends StatefulWidget {
  const PageRecherche({super.key});

  @override
  State<PageRecherche> createState() => _PageRechercheState();
}

class _PageRechercheState extends State<PageRecherche> {
  // Texte saisi par l'étudiant.
  String texte = '';

  // Flux des documents provenant de Firebase.
  late final Stream<List<Document>> documentsStream;

  @override
  void initState() {
    super.initState();

    // Écouter les documents Firestore en temps réel.
    documentsStream = DocumentService.ecouterDocuments();
  }

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;

    // Nettoyer et convertir le texte en minuscules.
    final String recherche = texte.trim().toLowerCase();

    return Scaffold(
      drawer: const DrawerPerso(
        routeActuelle: Routeur.routeRecherche,
      ),

      appBar: barreApp(
        context,
        titre: "Recherche",
      ),

      body: FondPage(
        child: Column(
          children: [

            // Barre de recherche.
            Padding(
              padding: const EdgeInsets.all(20),
              child: ChampRecherche(
                indice: "Titre, matière, filière, niveau...",
                onChanged: (valeur) {
                  setState(() {
                    texte = valeur;
                  });
                },
              ),
            ),

            // Récupération des documents depuis Firebase.
            Expanded(
              child: StreamBuilder<List<Document>>(
                stream: documentsStream,

                builder: (context, snapshot) {

                  // Chargement des documents.
                  if (snapshot.connectionState ==
                          ConnectionState.waiting &&
                      !snapshot.hasData) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  // Gestion des erreurs.
                  if (snapshot.hasError) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Text(
                          "Impossible de charger les documents.\n"
                          "${snapshot.error}",
                          textAlign: TextAlign.center,
                          style: StylesTexte.texte.copyWith(
                            color: s.error,
                          ),
                        ),
                      ),
                    );
                  }

                  // Liste des documents provenant de Firestore.
                  final List<Document> documents =
                      snapshot.data ?? [];

                  // Aucun texte saisi.
                  if (recherche.isEmpty) {
                    return const EtatVide(
                      icone: Icons.search,
                      titre: "Tape un mot pour chercher",
                      message:
                          "Recherche parmi les cours, TD, TP et épreuves de toutes les classes.",
                    );
                  }

                  // Recherche dans plusieurs champs.
                  final List<Document> resultats = documents
                      .where((d) {
                        return d.titre.toLowerCase().contains(recherche) ||
                            d.matiere.toLowerCase().contains(recherche) ||
                            d.filiere.toLowerCase().contains(recherche) ||
                            d.niveau.toLowerCase().contains(recherche) ||
                            d.type.toLowerCase().contains(recherche);
                      })
                      .toList();

                  // Aucun résultat.
                  if (resultats.isEmpty) {
                    return const EtatVide(
                      icone: Icons.description_outlined,
                      titre: "Aucun résultat",
                      message:
                          "Essaie un autre mot ou vérifie l'orthographe.",
                    );
                  }

                  // Afficher les résultats.
                  return ListView.builder(
                    padding: const EdgeInsets.fromLTRB(
                      20,
                      0,
                      20,
                      20,
                    ),

                    // Une ligne supplémentaire pour le nombre de résultats.
                    itemCount: resultats.length + 1,

                    itemBuilder: (context, index) {

                      // Nombre de résultats.
                      if (index == 0) {
                        return Padding(
                          padding: const EdgeInsets.only(
                            bottom: 12,
                          ),
                          child: Text(
                            '${resultats.length} '
                            '${resultats.length > 1 ? 'résultats' : 'résultat'}',
                            style: StylesTexte.texte.copyWith(
                              fontSize: 15,
                              color: s.onSurfaceVariant,
                            ),
                          ),
                        );
                      }

                      // Carte du document.
                      return CarteDocument(
                        document: resultats[index - 1],
                        avecPastilles: true,
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
