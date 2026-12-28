import 'package:flutter/material.dart';
import '../components/bouton_theme.dart';
import '../components/carte_document.dart';
import '../components/etat_vide.dart';
import '../data/donnees_exemples.dart';
import '../models/document.dart';
import '../utils/routeur.dart';
import '../utils/styles_texte.dart';

class PageDocuments extends StatefulWidget {
  const PageDocuments({super.key});

  @override
  State<PageDocuments> createState() => _PageDocumentsState();
}

class _PageDocumentsState extends State<PageDocuments> {
  // La phrase de l'état vide, selon le type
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

  // Ouvre la page d'ajout, puis rafraîchit la liste au retour
  void _ouvrirAjout(Map<String, dynamic> args) {
    Navigator.pushNamed(context, Routeur.routeAjout, arguments: args).then((valeur) {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;

    // Arguments envoyés par l'accueil
    final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    final String filiere = args['filiere'];
    final String niveau = args['niveau'];
    final String matiere = args['matiere'];

    final List<String> types = DonneesExemples.types;

    // Tous les documents de cette matière
    final List<Document> tous = DonneesExemples.documents
        .where((d) => d.filiere == filiere && d.niveau == niveau && d.matiere == matiere)
        .toList();

    return DefaultTabController(
      length: types.length,
      child: Scaffold(
        appBar: AppBar(
          title: Text(matiere),
          actions: const [BoutonTheme()],
        ),

        floatingActionButton: FloatingActionButton(
          tooltip: "Ajouter un document",
          onPressed: () => _ouvrirAjout(args),
          child: const Icon(Icons.add, size: 28),
        ),

        body: Column(
          children: [
            // Les 4 onglets
            Container(
              decoration: BoxDecoration(
                color: s.surface,
                border: Border(bottom: BorderSide(color: s.outline)),
              ),
              child: TabBar(
                indicatorSize: TabBarIndicatorSize.tab,
                indicatorWeight: 3,
                indicatorColor: s.primary,
                dividerColor: Colors.transparent,
                labelColor: s.primary,
                unselectedLabelColor: s.onSurfaceVariant,
                labelStyle: StylesTexte.texte.copyWith(fontSize: 15, fontWeight: FontWeight.w600),
                unselectedLabelStyle:
                    StylesTexte.texte.copyWith(fontSize: 15, fontWeight: FontWeight.w600),
                tabs: [
                  for (final t in types) Tab(text: t),
                ],
              ),
            ),

            // Le contenu de chaque onglet
            Expanded(
              child: TabBarView(
                children: [
                  for (final t in types)
                    _construireListe(tous.where((d) => d.type == t).toList(), t, args),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _construireListe(List<Document> docs, String type, Map<String, dynamic> args) {
    if (docs.isEmpty) {
      return EtatVide(
        icone: Icons.description_outlined,
        titre: "Aucun document pour le moment",
        message: _messageVide(type),
        texteBouton: "Ajouter un document",
        onBouton: () => _ouvrirAjout(args),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 90),
      itemCount: docs.length,
      itemBuilder: (context, index) {
        return CarteDocument(document: docs[index]);
      },
    );
  }
}
