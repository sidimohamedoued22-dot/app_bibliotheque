import 'package:flutter/material.dart';

import '../components/barre_app.dart';
import '../components/bouton_degrade.dart';
import '../components/carte_document.dart';
import '../components/etat_vide.dart';
import '../components/fond_page.dart';
import '../data/donnees_exemples.dart';
import '../models/document.dart';
import '../services/document_service.dart';
import '../utils/routeur.dart';
import '../utils/styles_texte.dart';

class PageDocuments extends StatefulWidget {
  const PageDocuments({super.key});

  @override
  State<PageDocuments> createState() => _PageDocumentsState();
}

class _PageDocumentsState extends State<PageDocuments> {

  // Flux des documents provenant de Firebase.
  late final Stream<List<Document>> documentsStream;

  @override
  void initState() {
    super.initState();

    // Écoute les modifications de Firestore en temps réel.
    documentsStream = DocumentService.ecouterDocuments();
  }

  // Message affiché lorsqu'un onglet est vide.
  String _messageVide(String type) {
    switch (type) {
      case 'Cours':
        return "Partage le premier cours avec ta classe.";

      case 'TD':
        return "Partage le premier TD avec ta classe.";

      case 'TP':
        return "Partage le premier TP avec ta classe.";

      default:
        return "Partage la première épreuve avec ta classe.";
    }
  }

  // Ouvrir la page d'ajout.
  void _ouvrirAjout(Map<String, dynamic> args) {
    Navigator.pushNamed(
      context,
      Routeur.routeAjout,
      arguments: args,
    );

    // Aucun setState nécessaire :
    // Firestore actualise automatiquement les documents.
  }

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;

    // Informations envoyées par la page d'accueil.
    final args = ModalRoute.of(context)!.settings.arguments
        as Map<String, dynamic>;

    final String filiere = args['filiere'];
    final String niveau = args['niveau'];
    final String matiere = args['matiere'];

    final List<String> types = DonneesExemples.types;

    return DefaultTabController(
      length: types.length,
      child: Scaffold(
        appBar: barreApp(
          context,
          titre: matiere,
        ),

        // Bouton pour ajouter un document.
        floatingActionButton: FabDegrade(
          tooltip: "Ajouter un document",
          onPressed: () => _ouvrirAjout(args),
        ),

        body: FondPage(
          child: Column(
            children: [

              // Les quatre onglets.
              Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: s.outline),
                  ),
                ),
                child: Material(
                  color: Colors.transparent,
                  child: TabBar(
                    indicatorSize: TabBarIndicatorSize.tab,
                    indicatorWeight: 3,
                    indicatorColor: s.secondary,
                    dividerColor: Colors.transparent,
                    labelColor: s.secondary,
                    unselectedLabelColor: s.onSurfaceVariant,
                    labelStyle: StylesTexte.texte.copyWith(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                    unselectedLabelStyle: StylesTexte.texte.copyWith(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                    tabs: [
                      for (final t in types)
                        Tab(text: t),
                    ],
                  ),
                ),
              ),

              // Documents récupérés depuis Firestore.
              Expanded(
                child: StreamBuilder<List<Document>>(
                  stream: documentsStream,

                  builder: (context, snapshot) {

                    // Chargement initial.
                    if (snapshot.connectionState ==
                            ConnectionState.waiting &&
                        !snapshot.hasData) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }

                    // Erreur Firebase.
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

                    // Tous les documents de Firestore.
                    final List<Document> documents =
                        snapshot.data ?? [];

                    // Filtrer selon la classe et la matière.
                    final List<Document> tous = documents
                        .where(
                          (d) =>
                              d.filiere == filiere &&
                              d.niveau == niveau &&
                              d.matiere == matiere,
                        )
                        .toList();

                    // Affichage des documents par type.
                    return TabBarView(
                      children: [
                        for (final t in types)
                          _construireListe(
                            tous
                                .where((d) => d.type == t)
                                .toList(),
                            t,
                            args,
                          ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Construire la liste des documents d'un onglet.
  Widget _construireListe(
    List<Document> docs,
    String type,
    Map<String, dynamic> args,
  ) {

    // Aucun document trouvé.
    if (docs.isEmpty) {
      return EtatVide(
        icone: Icons.description_outlined,
        titre: "Aucun document pour le moment",
        message: _messageVide(type),
        texteBouton: "Ajouter un document",
        onBouton: () => _ouvrirAjout(args),
      );
    }

    // Documents disponibles.
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 90),
      itemCount: docs.length,

      itemBuilder: (context, index) {
        return CarteDocument(
          document: docs[index],
        );
      },
    );
  }
}