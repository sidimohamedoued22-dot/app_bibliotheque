import 'package:flutter/material.dart';
import '../components/barre_app.dart';
import '../components/bouton_degrade.dart';
import '../components/champ_liste.dart';
import '../components/champ_texte.dart';
import '../components/fond_page.dart';
import '../components/message.dart';
import '../data/donnees_exemples.dart';
import '../models/etudiant.dart';
import '../services/auth_service.dart';
import '../services/stockage_service.dart';
import '../utils/session.dart';

// Modifier son prénom, son nom, sa filière et son niveau.
// L'e-mail sert à se connecter : il est affiché mais non modifiable.
class PageModifierProfil extends StatefulWidget {
  const PageModifierProfil({super.key});

  @override
  State<PageModifierProfil> createState() => _PageModifierProfilState();
}

class _PageModifierProfilState extends State<PageModifierProfil> {
  late TextEditingController prenomController;
  late TextEditingController nomController;
  late TextEditingController emailController;

  String? filiere;
  String? niveau;

  // Empêche d'enregistrer deux fois de suite.
  bool chargement = false;

  @override
  void initState() {
    super.initState();
    // On remplit le formulaire avec le profil actuel
    final etudiant = Session.etudiant;
    prenomController = TextEditingController(text: etudiant?.prenom ?? '');
    nomController = TextEditingController(text: etudiant?.nom ?? '');
    emailController = TextEditingController(text: etudiant?.email ?? '');
    filiere = etudiant?.filiere;
    niveau = etudiant?.niveau;
  }

  bool get formulaireComplet {
    return prenomController.text.trim().isNotEmpty &&
        nomController.text.trim().isNotEmpty &&
        filiere != null &&
        niveau != null &&
        !chargement;
  }

  Future<void> _enregistrer() async {
    final ancien = Session.etudiant;
    if (ancien == null) return;

    final Etudiant modifie = Etudiant(
      prenom: prenomController.text.trim(),
      nom: nomController.text.trim(),
      email: ancien.email,
      filiere: filiere!,
      niveau: niveau!,
    );

    setState(() => chargement = true);

    try {
      await AuthService.mettreAJourProfil(modifie);
      Session.etudiant = modifie;
      await StockageService.sauverEtudiant(modifie);

      if (!mounted) return;
      Message.succes(context, "Profil mis à jour");
      Navigator.pop(context); // retour au profil
    } catch (e) {
      if (!mounted) return;
      Message.erreur(context, "Enregistrement non confirmé : $e");
    } finally {
      if (mounted) setState(() => chargement = false);
    }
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
    return Scaffold(
      // Pas de menu ici : la flèche de retour apparaît toute seule
      appBar: barreApp(context, titre: "Modifier mon profil"),
      body: FondPage(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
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
                lectureSeule: true,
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
              BoutonDegrade(
                texte: chargement ? "Enregistrement..." : "Enregistrer",
                onPressed: formulaireComplet ? _enregistrer : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
