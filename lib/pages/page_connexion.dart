import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../components/bouton_degrade.dart';
import '../components/bouton_theme.dart';
import '../components/champ_texte.dart';
import '../components/fond_page.dart';
import '../models/etudiant.dart';
import '../services/auth_service.dart';
import '../services/stockage_service.dart';
import '../utils/routeur.dart';
import '../utils/session.dart';
import '../utils/styles_texte.dart';

class PageConnexion extends StatefulWidget {
  const PageConnexion({super.key});

  @override
  State<PageConnexion> createState() => _PageConnexionState();
}

class _PageConnexionState extends State<PageConnexion> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController motDePasseController =
      TextEditingController();

  bool chargement = false;
  String? erreurConnexion;

  bool get formulaireComplet {
    return emailController.text.trim().isNotEmpty &&
        motDePasseController.text.isNotEmpty &&
        !chargement;
  }

  Future<void> _connecter() async {
    if (!formulaireComplet) return;

    setState(() {
      chargement = true;
      erreurConnexion = null;
    });

    try {
      // Connexion Firebase et récupération du profil Firestore.
      final Etudiant etudiant = await AuthService.connecter(
        email: emailController.text.trim(),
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
        case 'invalid-email':
          message = 'Adresse e-mail invalide.';
          break;
        case 'user-not-found':
        case 'wrong-password':
        case 'invalid-credential':
          message = 'Adresse e-mail ou mot de passe incorrect.';
          break;
        case 'user-disabled':
          message = 'Ce compte a été désactivé.';
          break;
        case 'too-many-requests':
          message = 'Trop de tentatives. Réessaie plus tard.';
          break;
        case 'network-request-failed':
          message = 'Vérifie ta connexion Internet.';
          break;
        default:
          message = 'Erreur de connexion : ${e.message ?? e.code}';
      }

      setState(() {
        erreurConnexion = message;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        erreurConnexion = 'Impossible de se connecter : $e';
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
    emailController.dispose();
    motDePasseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;
    final bool sombre =
        Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: FondPage(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Logo ESMT et bouton de thème.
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

                const SizedBox(height: 32),

                Text(
                  'Connexion à Relais',
                  style: StylesTexte.titreEcran,
                ),

                const SizedBox(height: 8),

                Text(
                  'Retrouve tes cours et tes documents.',
                  style: StylesTexte.texte.copyWith(
                    fontSize: 16,
                    color: s.onSurfaceVariant,
                  ),
                ),

                const SizedBox(height: 32),

                // Adresse e-mail.
                ChampTexte(
                  etiquette: 'Adresse e-mail',
                  controller: emailController,
                  clavier: TextInputType.emailAddress,
                  onChanged: (valeur) => setState(() {}),
                ),

                const SizedBox(height: 16),

                // Mot de passe.
                ChampTexte(
                  etiquette: 'Mot de passe',
                  controller: motDePasseController,
                  masquerTexte: true,
                  onChanged: (valeur) => setState(() {}),
                ),

                const SizedBox(height: 24),

                // Message d'erreur.
                if (erreurConnexion != null) ...[
                  Text(
                    erreurConnexion!,
                    style: StylesTexte.texte.copyWith(
                      color: s.error,
                    ),
                  ),
                  const SizedBox(height: 16),
                ],

                // Indicateur de chargement.
                if (chargement) ...[
                  const Center(
                    child: CircularProgressIndicator(),
                  ),
                  const SizedBox(height: 16),
                ],

                // Bouton de connexion.
                BoutonDegrade(
                  texte: chargement
                      ? 'Connexion en cours...'
                      : 'Se connecter',
                  onPressed: formulaireComplet
                      ? _connecter
                      : null,
                ),

                const SizedBox(height: 24),

                // Redirection vers l'inscription.
                Center(
                  child: TextButton(
                    onPressed: chargement
                        ? null
                        : () {
                            Navigator.pushReplacementNamed(
                              context,
                              Routeur.routeInscription,
                            );
                          },
                    child: const Text(
                      'Pas encore de compte ? S’inscrire',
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