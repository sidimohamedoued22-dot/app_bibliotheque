import 'package:flutter/material.dart';
import '../components/barre_app.dart';
import '../components/bouton_degrade.dart';
import '../components/champ_liste.dart';
import '../components/champ_texte.dart';
import '../components/drawer_perso.dart';
import '../components/fond_page.dart';
import '../components/message.dart';
import '../data/donnees_exemples.dart';
import '../models/document.dart';
import '../services/document_service.dart';
import '../utils/couleurs_type.dart';
import '../utils/routeur.dart';
import '../utils/session.dart';
import '../utils/styles_texte.dart';

class PageAjout extends StatefulWidget {
  const PageAjout({super.key});

  @override
  State<PageAjout> createState() => _PageAjoutState();
}

class _PageAjoutState extends State<PageAjout> {
  final TextEditingController titreController = TextEditingController();
  final TextEditingController lienController = TextEditingController();

  String? filiere;
  String? niveau;
  String? matiere;
  String? type;

  // Devient true quand on a déjà essayé d'ajouter (pour montrer les erreurs)
  bool tentative = false;

  // Empêche plusieurs enregistrements simultanés.
  bool chargement = false;

  // Pour remplir les choix une seule fois au début
  bool _initialise = false;

 Future<void> _ajouter() async {
  // Empêcher les doubles clics.
  if (chargement) return;

  setState(() {
    tentative = true;
  });

  // Vérification des champs obligatoires.
  if (titreController.text.trim().isEmpty ||
      lienController.text.trim().isEmpty ||
      filiere == null ||
      niveau == null ||
      matiere == null ||
      type == null) {
    Message.erreur(context, "Remplis tous les champs");
    return;
  }

  // Vérifier que le lien est une URL HTTP ou HTTPS valide.
  final lien = lienController.text.trim();
  final uri = Uri.tryParse(lien);

  if (uri == null ||
      !uri.hasAuthority ||
      (uri.scheme != 'https' && uri.scheme != 'http')) {
    Message.erreur(context, "Entre un lien valide commençant par https://");
    return;
  }

  setState(() {
    chargement = true;
  });

  try {
    // Construire le document à enregistrer.
    final document = Document(
      titre: titreController.text.trim(),
      lien: lien,
      filiere: filiere!,
      niveau: niveau!,
      matiere: matiere!,
      type: type!,
    );

    // Enregistrement dans Cloud Firestore.
    // DocumentService ajoute automatiquement l'UID Firebase
    // de l'auteur et la date d'ajout.
    await DocumentService.ajouterDocument(document);

    if (!mounted) return;

    Message.succes(context, "Document ajouté dans Firebase");

    // Réinitialiser les champs pour un nouvel ajout.
    setState(() {
      titreController.clear();
      lienController.clear();
      tentative = false;
    });
  } catch (e) {
    if (!mounted) return;

    Message.erreur(
      context,
      "Impossible d'ajouter le document : $e",
    );
  } finally {
    if (mounted) {
      setState(() {
        chargement = false;
      });
    }
  }
}

  @override
  void dispose() {
    titreController.dispose();
    lienController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool sombre = Theme.of(context).brightness == Brightness.dark;

    // Premier affichage : on pré-remplit les choix
    if (!_initialise) {
      final arguments = ModalRoute.of(context)?.settings.arguments;
      if (arguments != null) {
        // On arrive depuis une matière
        final args = arguments as Map<String, dynamic>;
        filiere = args['filiere'];
        niveau = args['niveau'];
        matiere = args['matiere'];
      } else {
        // On arrive depuis le menu : la classe de l'étudiant
        filiere = Session.etudiant?.filiere;
        niveau = Session.etudiant?.niveau;
      }
      _initialise = true;
    }

    // Les matières de la filière et du niveau choisis
    final List<String> matieresPossibles = (filiere == null || niveau == null)
        ? []
        : DonneesExemples.matieres
            .where((m) => m['filiere'] == filiere && m['niveau'] == niveau)
            .map((m) => m['nom'] as String)
            .toList();

    return Scaffold(
      drawer: const DrawerPerso(routeActuelle: Routeur.routeAjout),
      appBar: barreApp(context, titre: "Ajouter un document"),
      body: FondPage(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ChampTexte(
                etiquette: "Titre",
                indice: "Titre du document",
                controller: titreController,
                erreur: (tentative && titreController.text.trim().isEmpty)
                    ? "Le titre est vide"
                    : null,
              ),
              const SizedBox(height: 16),
              ChampTexte(
                etiquette: "Lien",
                indice: "https://…",
                controller: lienController,
                clavier: TextInputType.url,
                erreur: (tentative && lienController.text.trim().isEmpty)
                    ? "Le lien est vide"
                    : null,
              ),
              const SizedBox(height: 16),
              ChampListe(
                etiquette: "Filière",
                indice: "Choisir la filière",
                valeur: filiere,
                elements: DonneesExemples.filieres,
                onChanged: (valeur) {
                  setState(() {
                    filiere = valeur;
                    matiere = null; // la matière dépend de la classe
                  });
                },
              ),
              const SizedBox(height: 16),
              ChampListe(
                etiquette: "Niveau",
                indice: "Choisir le niveau",
                valeur: niveau,
                elements: DonneesExemples.niveaux,
                onChanged: (valeur) {
                  setState(() {
                    niveau = valeur;
                    matiere = null;
                  });
                },
              ),
              const SizedBox(height: 16),
              ChampListe(
                etiquette: "Matière",
                indice: "Choisir la matière",
                valeur: matiere,
                elements: matieresPossibles,
                actif: matieresPossibles.isNotEmpty,
                onChanged: (valeur) {
                  setState(() {
                    matiere = valeur;
                  });
                },
              ),
              const SizedBox(height: 16),

              // Choix du type : 4 pastilles de couleur
              Text(
                "Type",
                style: StylesTexte.texte.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  for (final t in DonneesExemples.types)
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(
                          right: t == DonneesExemples.types.last ? 0 : 8,
                        ),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(22),
                          onTap: () {
                            setState(() {
                              type = t;
                            });
                          },
                          child: Container(
                            height: 44,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: CouleursType.fond(t, sombre),
                              borderRadius: BorderRadius.circular(22),
                              border: Border.all(
                                // contour épais seulement sur le type choisi
                                color: type == t
                                    ? CouleursType.texte(t, sombre)
                                    : Colors.transparent,
                                width: 2,
                              ),
                            ),
                            child: Text(
                              t,
                              style: StylesTexte.texte.copyWith(
                                fontWeight: FontWeight.w600,
                                color: CouleursType.texte(t, sombre),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 24),

              if (chargement) ...[
  const Center(
    child: CircularProgressIndicator(),
  ),
  const SizedBox(height: 16),
],

BoutonDegrade(
  texte: chargement ? "Enregistrement..." : "Ajouter",
  onPressed: chargement ? null : _ajouter,
),
            ],
          ),
        ),
      ),
    );
  }
}
