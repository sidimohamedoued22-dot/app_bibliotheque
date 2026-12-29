import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../components/bouton_degrade.dart';
import '../components/bouton_theme.dart';
import '../components/champ_liste.dart';
import '../components/champ_texte.dart';
import '../components/fond_page.dart';
import '../data/donnees_exemples.dart';
import '../models/etudiant.dart';
import '../services/auth_service.dart';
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

  final TextEditingController motDePasseController = TextEditingController();
  final TextEditingController confirmationController = TextEditingController();

  String? filiere;
  String? niveau;

  bool chargement = false;
  String? erreurInscription;

  bool get emailValide {
    return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
        .hasMatch(emailController.text.trim());
  }

  bool get motDePasseValide {
    return motDePasseController.text.length >= 6;
  }

  bool get motsDePasseIdentiques {
    return motDePasseController.text == confirmationController.text;
  }

  bool get formulaireComplet {
    return prenomController.text.trim().isNotEmpty &&
        nomController.text.trim().isNotEmpty &&
        emailValide &&
        filiere != null &&
        niveau != null &&
        motDePasseValide &&
        motsDePasseIdentiques &&
        confirmationController.text.isNotEmpty &&
        !chargement;
  }

  Future<void> _creerProfil() async {
    if (!formulaireComplet) return;

    setState(() {
      chargement = true;
      erreurInscription = null;
    });

    final etudiant = Etudiant(
      prenom: prenomController.text.trim(),
      nom: nomController.text.trim(),
      email: emailController.text.trim(),
      filiere: filiere!,
      niveau: niveau!,
    );

    try {
      // Créer le compte Firebase et enregistrer le profil Firestore.
      await AuthService.inscrire(
        etudiant: etudiant,
        motDePasse: motDePasseController.text,
      );

      if (!mounted) return;

      // Conserver la compatibilité avec les pages existantes.
      Session.etudiant = etudiant;
      await StockageService.sauverEtudiant(etudiant);

      if (!mounted) return;

      Navigator.pushNamedAndRemoveUntil(
        context,
        Routeur.routeAccueil,
        (route) => false,
      );
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;

      String message;

      switch (e.code) {
        case 'email-already-in-use':
          message = 'Cette adresse e-mail possède déjà un compte.';
          break;
        case 'invalid-email':
          message = 'Cette adresse e-mail est invalide.';
          break;
        case 'weak-password':
          message = 'Le mot de passe est trop faible.';
          break;
        case 'network-request-failed':
          message = 'Vérifie ta connexion Internet.';
          break;
        default:
          message = 'Erreur Firebase : ${e.message ?? e.code}';
      }

      setState(() {
        erreurInscription = message;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        erreurInscription =
            'Impossible de terminer l’inscription : $e';
      });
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
    prenomController.dispose();
    nomController.dispose();
    emailController.dispose();
    motDePasseController.dispose();
    confirmationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;
    final bool sombre =
        Theme.of(context).brightness == Brightness.dark;

    final String? erreurEmail =
        (emailController.text.isNotEmpty && !emailValide)
            ? 'Adresse email invalide'
            : null;

    final String? erreurMotDePasse =
        (motDePasseController.text.isNotEmpty && !motDePasseValide)
            ? 'Le mot de passe doit contenir au moins 6 caractères.'
            : null;

    final String? erreurConfirmation =
        (confirmationController.text.isNotEmpty &&
                !motsDePasseIdentiques)
            ? 'Les mots de passe ne correspondent pas.'
            : null;

    return Scaffold(
      body: FondPage(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Logo de l'école et bouton de thème.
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
                        errorBuilder: (context, erreur, trace) {
                          return const Center(
                            child: Text(
                              'ESMT',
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

                Text(
                  'Bienvenue sur Relais',
                  style: StylesTexte.titreEcran,
                ),

                const SizedBox(height: 8),

                Text(
                  'Les cours de ton école, au même endroit.',
                  style: StylesTexte.texte.copyWith(
                    fontSize: 16,
                    color: s.onSurfaceVariant,
                  ),
                ),

                const SizedBox(height: 24),

                ChampTexte(
                  etiquette: 'Prénom',
                  controller: prenomController,
                  majuscules: TextCapitalization.words,
                  onChanged: (valeur) => setState(() {}),
                ),

                const SizedBox(height: 16),

                ChampTexte(
                  etiquette: 'Nom',
                  controller: nomController,
                  majuscules: TextCapitalization.words,
                  onChanged: (valeur) => setState(() {}),
                ),

                const SizedBox(height: 16),

                ChampTexte(
                  etiquette: 'Email',
                  controller: emailController,
                  clavier: TextInputType.emailAddress,
                  erreur: erreurEmail,
                  onChanged: (valeur) => setState(() {}),
                ),

                const SizedBox(height: 16),

                ChampListe(
                  etiquette: 'Filière',
                  indice: 'Choisir une filière',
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
                  etiquette: 'Niveau',
                  indice: 'Choisir un niveau',
                  valeur: niveau,
                  elements: DonneesExemples.niveaux,
                  onChanged: (valeur) {
                    setState(() {
                      niveau = valeur;
                    });
                  },
                ),

                const SizedBox(height: 16),

                // Nouveau : mot de passe Firebase.
                ChampTexte(
                  etiquette: 'Mot de passe',
                  indice: 'Au moins 6 caractères',
                  controller: motDePasseController,
                  masquerTexte: true,
                  erreur: erreurMotDePasse,
                  onChanged: (valeur) => setState(() {}),
                ),

                const SizedBox(height: 16),

                // Nouveau : confirmation du mot de passe.
                ChampTexte(
                  etiquette: 'Confirmer le mot de passe',
                  controller: confirmationController,
                  masquerTexte: true,
                  erreur: erreurConfirmation,
                  onChanged: (valeur) => setState(() {}),
                ),

                const SizedBox(height: 24),

                // Affichage des erreurs Firebase.
                if (erreurInscription != null) ...[
                  Text(
                    erreurInscription!,
                    style: StylesTexte.texte.copyWith(
                      color: s.error,
                    ),
                  ),
                  const SizedBox(height: 16),
                ],

                if (chargement) ...[
                  const Center(
                    child: CircularProgressIndicator(),
                  ),
                  const SizedBox(height: 16),
                ],

                BoutonDegrade(
                  texte: chargement
                      ? 'Création du compte...'
                      : 'Créer mon compte',
                  onPressed: formulaireComplet
                      ? _creerProfil
                      : null,
                ),
                const SizedBox(height: 24),

Center(
  child: TextButton(
    onPressed: chargement
        ? null
        : () {
            Navigator.pushReplacementNamed(
              context,
              Routeur.routeConnexion,
            );
          },
    child: const Text(
      'Déjà inscrit ? Se connecter',
    ),
  ),
),
              ],
            ),
          ),
        ),
      ),
    );
  }
}