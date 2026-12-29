import 'package:flutter/material.dart';
import '../components/barre_app.dart';
import '../components/bouton_degrade.dart';
import '../components/champ_liste.dart';
import '../components/champ_texte.dart';
import '../components/fond_page.dart';
import '../components/message.dart';
import '../data/donnees_exemples.dart';
import '../models/etudiant.dart';
import '../services/stockage_service.dart';
import '../utils/session.dart';

// Modifier son prénom, son nom, son email, sa filière et son niveau.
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

  bool get emailValide {
    return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
        .hasMatch(emailController.text.trim());
  }

  bool get formulaireComplet {
    return prenomController.text.trim().isNotEmpty &&
        nomController.text.trim().isNotEmpty &&
        emailValide &&
        filiere != null &&
        niveau != null;
  }

  void _enregistrer() {
    final ancien = Session.etudiant;
    if (ancien == null) return;

    final String nouvelEmail = emailController.text.trim();

    final Etudiant modifie = Etudiant(
      prenom: prenomController.text.trim(),
      nom: nomController.text.trim(),
      email: nouvelEmail,
      filiere: filiere!,
      niveau: niveau!,
    );

    // L'email sert à retrouver "mes documents".
    // S'il change, on le change aussi dans les documents déjà ajoutés.
    if (nouvelEmail != ancien.email) {
      final documents = DonneesExemples.documents;
      for (int i = 0; i < documents.length; i++) {
        if (documents[i].auteur == ancien.email) {
          documents[i] = documents[i].avecAuteur(nouvelEmail);
        }
      }
      StockageService.sauverDocuments();
    }

    Session.etudiant = modifie;
    StockageService.sauverEtudiant(modifie);

    Message.succes(context, "Profil mis à jour");
    Navigator.pop(context); // retour au profil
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
    final String? erreurEmail =
        (emailController.text.isNotEmpty && !emailValide)
            ? "Adresse email invalide"
            : null;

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
              BoutonDegrade(
                texte: "Enregistrer",
                onPressed: formulaireComplet ? _enregistrer : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
