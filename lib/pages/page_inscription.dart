import 'package:flutter/material.dart';
import '../components/bouton_theme.dart';
import '../components/champ_liste.dart';
import '../components/champ_texte.dart';
import '../components/logo_relais.dart';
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

    // L'erreur s'affiche dès qu'on a tapé quelque chose d'invalide
    final String? erreurEmail =
        (emailController.text.isNotEmpty && !emailValide)
            ? "Adresse email invalide"
            : null;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Logo à gauche, lune / soleil à droite
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [LogoRelais(taille: 64), BoutonTheme()],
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

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  // null = bouton grisé
                  onPressed: formulaireComplet ? _creerProfil : null,
                  child: const Text("Créer mon profil"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
