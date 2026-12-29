import 'package:flutter/material.dart';
import '../components/bouton_degrade.dart';
import '../components/bouton_theme.dart';
import '../components/champ_liste.dart';
import '../components/champ_texte.dart';
import '../components/fond_page.dart';
import '../data/donnees_exemples.dart';
import '../models/etudiant.dart';
import '../services/stockage_service.dart';
import '../utils/routeur.dart';
import '../utils/session.dart';
import '../utils/styles_texte.dart';

class PageInscription extends StatefulWidget {
  const PageInscription({super.key});

  @override
  State<PageInscription> createState() => _PageInscriptionState();
}

class _PageInscriptionState extends State<PageInscription> {
  final TextEditingController prenomController = TextEditingController();
  final TextEditingController nomController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  String? filiere;
  String? niveau;

  // L'email est valide s'il ressemble à quelque chose@domaine.com
  bool get emailValide {
    return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
        .hasMatch(emailController.text.trim());
  }

  // Le bouton est actif seulement quand tout est rempli
  bool get formulaireComplet {
    return prenomController.text.trim().isNotEmpty &&
        nomController.text.trim().isNotEmpty &&
        emailValide &&
        filiere != null &&
        niveau != null;
  }

  void _creerProfil() {
    final etudiant = Etudiant(
      prenom: prenomController.text.trim(),
      nom: nomController.text.trim(),
      email: emailController.text.trim(),
      filiere: filiere!,
      niveau: niveau!,
    );

    Session.etudiant = etudiant;
    StockageService.sauverEtudiant(etudiant);

    Navigator.pushNamedAndRemoveUntil(
      context,
      Routeur.routeAccueil,
      (predicate) => false,
    );
  }

  @override
  void dispose() {
    prenomController.dispose();
    nomController.dispose();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;
    final bool sombre = Theme.of(context).brightness == Brightness.dark;

    // L'erreur s'affiche dès qu'on a tapé quelque chose d'invalide
    final String? erreurEmail =
        (emailController.text.isNotEmpty && !emailValide)
            ? "Adresse email invalide"
            : null;

    return Scaffold(
      body: FondPage(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Logo de l'école à gauche, lune / soleil à droite
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 178,
                      height: 88,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(22),
                        boxShadow: [
                          BoxShadow(
                            color: sombre
                                ? const Color(0x66000000)
                                : const Color(0x261F2A6D),
                            blurRadius: 18,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Image.asset(
                        'assets/images/logo_esmt.png',
                        fit: BoxFit.contain,
                        // Si l'image est introuvable, on affiche juste le nom
                        errorBuilder: (context, erreur, trace) {
                          return const Center(
                            child: Text(
                              "ESMT",
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1F2A6D),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    BoutonTheme(couleur: s.onSurface),
                  ],
                ),
                const SizedBox(height: 24),
                Text("Bienvenue sur Relais", style: StylesTexte.titreEcran),
                const SizedBox(height: 8),
                Text(
                  "Les cours de ton école, au même endroit.",
                  style: StylesTexte.texte.copyWith(
                    fontSize: 16,
                    color: s.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 24),

                ChampTexte(
                  etiquette: "Prénom",
                  controller: prenomController,
                  majuscules: TextCapitalization.words,
                  onChanged: (valeur) => setState(() {}),
                ),
                const SizedBox(height: 16),
                ChampTexte(
                  etiquette: "Nom",
                  controller: nomController,
                  majuscules: TextCapitalization.words,
                  onChanged: (valeur) => setState(() {}),
                ),
                const SizedBox(height: 16),
                ChampTexte(
                  etiquette: "Email",
                  controller: emailController,
                  clavier: TextInputType.emailAddress,
                  erreur: erreurEmail,
                  onChanged: (valeur) => setState(() {}),
                ),
                const SizedBox(height: 16),
                ChampListe(
                  etiquette: "Filière",
                  indice: "Choisir une filière",
                  valeur: filiere,
                  elements: DonneesExemples.filieres,
                  onChanged: (valeur) {
                    setState(() {
                      filiere = valeur;
                    });
                  },
                ),
                const SizedBox(height: 16),
                ChampListe(
                  etiquette: "Niveau",
                  indice: "Choisir un niveau",
                  valeur: niveau,
                  elements: DonneesExemples.niveaux,
                  onChanged: (valeur) {
                    setState(() {
                      niveau = valeur;
                    });
                  },
                ),
                const SizedBox(height: 24),

                // null = bouton grisé
                BoutonDegrade(
                  texte: "Créer mon profil",
                  onPressed: formulaireComplet ? _creerProfil : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
