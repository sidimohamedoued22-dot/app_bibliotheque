import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../components/bouton_theme.dart';
import '../components/champ_recherche.dart';
import '../components/dialogue_classe.dart';
import '../components/drawer_perso.dart';
import '../components/etat_vide.dart';
import '../components/fond_page.dart';
import '../components/vagues.dart';
import '../data/donnees_exemples.dart';
import '../models/document.dart';
import '../utils/couleurs_type.dart';
import '../utils/routeur.dart';
import '../utils/session.dart';
import '../utils/styles_texte.dart';
import '../utils/theme_perso.dart';

class PageAccueil extends StatefulWidget {
  const PageAccueil({super.key});

  @override
  State<PageAccueil> createState() => _PageAccueilState();
}

class _PageAccueilState extends State<PageAccueil> {
  // Sert à ouvrir le menu depuis notre propre bouton (cette page n'a pas d'AppBar)
  final GlobalKey<ScaffoldState> _cle = GlobalKey<ScaffoldState>();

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

  // Le grand en-tête dégradé : menu, titre, bonjour et pastille de la classe
  Widget _entete(BuildContext context, String prenom) {
    final bool sombre = Theme.of(context).brightness == Brightness.dark;
    final double haut = MediaQuery.of(context).padding.top;

    return Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: ThemePerso.degradeBarre(sombre),
        ),
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(36)),
      ),
      child: Stack(
        children: [
          // Les lignes ondulées derrière le texte
          const Positioned.fill(child: Vagues()),
          Padding(
            // 44 en bas : la barre de recherche vient se poser sur le bord
            padding: EdgeInsets.fromLTRB(12, haut + 8, 12, 44),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    IconButton(
                      tooltip: "Menu",
                      onPressed: () => _cle.currentState?.openDrawer(),
                      icon: const Icon(Icons.menu, color: Colors.white),
                    ),
                    Expanded(
                      child: Text(
                        "Accueil",
                        textAlign: TextAlign.center,
                        style: StylesTexte.titreSection.copyWith(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const BoutonTheme(couleur: Colors.white),
                  ],
                ),
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Bonjour $prenom",
                        style: StylesTexte.titreEcran.copyWith(
                          fontSize: 30,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 14),
                      _pastilleClasse(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // La pastille de la classe : un clic ouvre le choix d'une autre classe
  Widget _pastilleClasse() {
    return InkWell(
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
          color: const Color(0x38FFFFFF),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0x59FFFFFF)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Flexible : si le texte est trop long, il est coupé avec "…"
            Flexible(
              child: Text(
                '$filiere · $niveau',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: StylesTexte.texte.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(width: 6),
            const Icon(Icons.keyboard_arrow_down, size: 20, color: Colors.white),
          ],
        ),
      ),
    );
  }

  // Le petit graphique de 4 barres : une par type de document
  Widget _graphique(List<Document> docs) {
    final List<int> nombres = [];
    for (final type in DonneesExemples.types) {
      nombres.add(docs.where((d) => d.type == type).length);
    }

    int maximum = 1;
    for (final n in nombres) {
      if (n > maximum) maximum = n;
    }

    final List<Widget> barres = [];
    for (int i = 0; i < DonneesExemples.types.length; i++) {
      final double hauteur = nombres[i] == 0 ? 8 : 14 + 32 * nombres[i] / maximum;
      barres.add(
        Container(
          width: 8,
          height: hauteur,
          margin: const EdgeInsets.only(left: 5),
          decoration: BoxDecoration(
            color: CouleursType.barre(DonneesExemples.types[i]),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      );
    }

    return SizedBox(
      height: 46,
      child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: barres),
    );
  }

  // La carte d'une matière
  Widget _carteMatiere(BuildContext context, Map<String, dynamic> matiere, int index) {
    final String nom = matiere['nom'];
    final List<Color> couleurs =
        ThemePerso.degradesCartes[index % ThemePerso.degradesCartes.length];

    final List<Document> docs = DonneesExemples.documents
        .where((d) => d.filiere == filiere && d.niveau == niveau && d.matiere == nom)
        .toList();

    // Coins arrondis de tailles différentes, comme dans le design
    const BorderRadius rayon = BorderRadius.only(
      topLeft: Radius.circular(14),
      topRight: Radius.circular(26),
      bottomRight: Radius.circular(30),
      bottomLeft: Radius.circular(14),
    );

    return Container(
      constraints: const BoxConstraints(minHeight: 150),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: couleurs,
        ),
        borderRadius: rayon,
        boxShadow: [
          BoxShadow(
            color: couleurs.last.withAlpha(90),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: rayon,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              Navigator.pushNamed(
                context,
                Routeur.routeDocuments,
                arguments: {'filiere': filiere, 'niveau': niveau, 'matiere': nom},
              );
            },
            child: Stack(
              children: [
                const Positioned.fill(child: Vagues()),
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Carré "verre" avec l'icône
                          Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              color: const Color(0x2EFFFFFF),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: const Color(0x4DFFFFFF)),
                            ),
                            child: Icon(matiere['icone'], size: 22, color: Colors.white),
                          ),
                          const Spacer(),
                          _graphique(docs),
                        ],
                      ),
                      const SizedBox(height: 16),
                      // Spacer pousse le nom tout en bas de la carte
                      const Spacer(),
                      // Le nom s'écrit en entier, même s'il est long
                      Text(
                        nom,
                        style: StylesTexte.titreCarte.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${docs.length} ${docs.length > 1 ? 'documents' : 'document'}',
                        style: StylesTexte.texte.copyWith(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Les cartes sur 2 colonnes. Chaque ligne prend la hauteur de sa carte
  // la plus haute (IntrinsicHeight), pour que les noms longs ne soient pas coupés.
  Widget _grille(BuildContext context, List<Map<String, dynamic>> matieres) {
    final List<Widget> lignes = [];

    // On avance de 2 en 2 : une ligne = deux cartes
    for (int i = 0; i < matieres.length; i += 2) {
      final bool aUnVoisin = i + 1 < matieres.length;

      lignes.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: _carteMatiere(context, matieres[i], i)),
                const SizedBox(width: 14),
                Expanded(
                  child: aUnVoisin
                      ? _carteMatiere(context, matieres[i + 1], i + 1)
                      : const SizedBox(),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Column(children: lignes);
  }

  @override
  Widget build(BuildContext context) {
    final String prenom = Session.etudiant?.prenom ?? '';

    // Les matières de la classe affichée
    final List<Map<String, dynamic>> matieres = DonneesExemples.matieres
        .where((m) => m['filiere'] == filiere && m['niveau'] == niveau)
        .toList();

    return Scaffold(
      key: _cle,
      drawer: const DrawerPerso(routeActuelle: Routeur.routeAccueil),
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        // Icônes blanches dans la barre d'état (le haut de la page est foncé)
        value: SystemUiOverlayStyle.light,
        child: FondPage(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              // L'en-tête, avec la barre de recherche posée sur son bord bas.
              // Le Stack contient l'en-tête + 28 px libres en dessous :
              // la recherche (56 px de haut) est collée en bas du Stack.
              Stack(
                children: [
                  Column(
                    children: [
                      _entete(context, prenom),
                      const SizedBox(height: 28),
                    ],
                  ),
                  Positioned(
                    left: 20,
                    right: 20,
                    bottom: 0,
                    child: ChampRecherche(
                      indice: "Rechercher un document",
                      lectureSeule: true,
                      onTap: () => Navigator.pushNamed(context, Routeur.routeRecherche),
                    ),
                  ),
                ],
              ),

              Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
                child: matieres.isEmpty
                    ? const EtatVide(
                        icone: Icons.menu_book_outlined,
                        titre: "Aucune matière",
                        message: "Il n'y a pas encore de matière pour cette classe.",
                      )
                    : _grille(context, matieres),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
