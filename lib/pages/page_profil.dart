
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../components/avatar_initiales.dart';
import '../components/barre_app.dart';
import '../components/carte_document.dart';
import '../components/drawer_perso.dart';
import '../components/fond_page.dart';
import '../components/message.dart';

import '../data/donnees_exemples.dart';
import '../models/document.dart';
import '../services/auth_service.dart';
import '../services/document_service.dart';
import '../services/stockage_service.dart';

import '../utils/routeur.dart';
import '../utils/session.dart';
import '../utils/styles_texte.dart';

class PageProfil extends StatefulWidget {
  const PageProfil({super.key});

  @override
  State<PageProfil> createState() => _PageProfilState();
}

class _PageProfilState extends State<PageProfil> {

  // Flux des documents provenant de Firebase.
  late final Stream<List<Document>> documentsStream;

  @override
  void initState() {
    super.initState();

    // Écouter les documents en temps réel.
    documentsStream = DocumentService.ecouterDocuments();
  }

  // Ouvre la page de modification du profil.
  void _modifierProfil() {
    Navigator.pushNamed(
      context,
      Routeur.routeModifierProfil,
    ).then((valeur) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  // Supprimer un document de Firestore.
  Future<void> _supprimer(Document document) async {

    final s = Theme.of(context).colorScheme;

    // Demander une confirmation.
    final bool? confirme = await showDialog<bool>(
      context: context,

      builder: (context) {
        return AlertDialog(
          backgroundColor: s.surface,
          surfaceTintColor: Colors.transparent,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),

          title: Text(
            "Supprimer ce document ?",
            style: StylesTexte.titreSection,
          ),

          content: Text(
            "« ${document.titre} » sera retiré de l'application.",
            style: StylesTexte.texte,
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text("Annuler"),
            ),

            TextButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              style: TextButton.styleFrom(
                foregroundColor: s.error,
              ),
              child: const Text("Supprimer"),
            ),
          ],
        );
      },
    );

    // Vérifier la confirmation et l'existence de la page.
    if (confirme != true || !mounted) return;

    try {

      // Supprimer réellement le document dans Firestore.
      await DocumentService.supprimerDocument(document);

      if (!mounted) return;

      // Le StreamBuilder actualisera automatiquement la liste.
      Message.succes(
        context,
        "Document supprimé avec succès",
      );

    } catch (e) {

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Erreur lors de la suppression : $e",
          ),
        ),
      );
    }
  }

  // Déconnexion de l'étudiant.
  Future<void> _deconnecter() async {

    try {

      // 1. Déconnecter Firebase Authentication.
      await AuthService.deconnecter();

      // 2. Supprimer les informations locales de l'étudiant.
      await StockageService.supprimerEtudiant();

      // 3. Vider la session.
      Session.etudiant = null;

      if (!mounted) return;

      // 4. Retourner à la page de connexion.
      Navigator.pushNamedAndRemoveUntil(
        context,
        Routeur.routeConnexion,
        (route) => false,
      );

    } catch (e) {

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Erreur lors de la déconnexion : $e',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    final s = Theme.of(context).colorScheme;

    final bool sombre =
        Theme.of(context).brightness == Brightness.dark;

    final etudiant = Session.etudiant;

    // Récupérer l'identifiant Firebase de l'étudiant connecté.
    final String? uid = FirebaseAuth.instance.currentUser?.uid;

    return Scaffold(

      drawer: const DrawerPerso(
        routeActuelle: Routeur.routeProfil,
      ),

      appBar: barreApp(
        context,
        titre: "Mon profil",
      ),

      body: FondPage(
        child: etudiant == null

            ? const Center(
                child: Text("Aucun étudiant connecté."),
              )

            : ListView(
                padding: const EdgeInsets.all(20),

                children: [

                  // =========================================
                  // 1. INFORMATIONS PERSONNELLES
                  // =========================================

                  Row(
                    children: [

                      AvatarInitiales(
                        initiales: etudiant.initiales,
                        rayon: 35,
                      ),

                      const SizedBox(width: 16),

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,

                          children: [

                            Text(
                              etudiant.nomComplet,
                              style: StylesTexte.titreSection.copyWith(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                              ),
                            ),

                            const SizedBox(height: 2),

                            Text(
                              etudiant.email,
                              style: StylesTexte.texte.copyWith(
                                fontSize: 15,
                                color: s.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // =========================================
                  // 2. INFORMATIONS SUR LA CLASSE
                  // =========================================

                  Container(
                    padding: const EdgeInsets.all(16),

                    decoration: BoxDecoration(
                      color: s.surface,

                      borderRadius: BorderRadius.circular(16),

                      border: Border.all(
                        color: s.outline,
                      ),

                      boxShadow: sombre
                          ? []
                          : const [
                              BoxShadow(
                                color: Color(0x141F2A6D),
                                blurRadius: 18,
                                offset: Offset(0, 6),
                              ),
                            ],
                    ),

                    child: Column(
                      children: [

                        Row(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,

                          children: [

                            Expanded(
                              child: _info(
                                context,
                                "Filière",
                                etudiant.filiere,
                              ),
                            ),

                            Expanded(
                              child: _info(
                                context,
                                "Niveau",
                                DonneesExemples.nomNiveau(
                                  etudiant.niveau,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),

                        SizedBox(
                          width: double.infinity,

                          child: OutlinedButton(
                            onPressed: _modifierProfil,

                            child: const Text(
                              "Modifier mon profil",
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // =========================================
                  // 3. MES DOCUMENTS AJOUTÉS
                  // =========================================

                  Text(
                    "Mes documents ajoutés",
                    style: StylesTexte.titreSection,
                  ),

                  const SizedBox(height: 12),

                  // Écouter les documents Firebase.
                  StreamBuilder<List<Document>>(
                    stream: documentsStream,

                    builder: (context, snapshot) {

                      // Chargement des documents.
                      if (snapshot.connectionState ==
                              ConnectionState.waiting &&
                          !snapshot.hasData) {

                        return const Padding(
                          padding: EdgeInsets.all(20),

                          child: Center(
                            child: CircularProgressIndicator(),
                          ),
                        );
                      }

                      // Gestion des erreurs.
                      if (snapshot.hasError) {

                        return Text(
                          "Impossible de charger tes documents.\n"
                          "${snapshot.error}",

                          style: StylesTexte.texte.copyWith(
                            color: s.error,
                          ),
                        );
                      }

                      // Si aucun compte Firebase n'est connecté.
                      if (uid == null) {

                        return Text(
                          "Impossible d'identifier ton compte.",
                          style: StylesTexte.texte.copyWith(
                            color: s.onSurfaceVariant,
                          ),
                        );
                      }

                      // Tous les documents reçus de Firestore.
                      final List<Document> tousDocuments =
                          snapshot.data ?? [];

                      // Ne conserver que les documents de l'étudiant connecté.
                      final List<Document> mesDocuments =
                          tousDocuments.where((doc) {
                        return doc.auteur == uid;
                      }).toList();

                      // Afficher un message si aucun document.
                      if (mesDocuments.isEmpty) {

                        return Text(
                          "Tu n'as encore rien ajouté.",

                          style: StylesTexte.texte.copyWith(
                            color: s.onSurfaceVariant,
                          ),
                        );
                      }

                      // Afficher les documents de l'étudiant.
                      return Column(
                        children: [

                          for (final doc in mesDocuments)

                            CarteDocument(
                              document: doc,

                              // Supprimer le document.
                              onSupprimer: () {
                                _supprimer(doc);
                              },
                            ),
                        ],
                      );
                    },
                  ),

                  const SizedBox(height: 12),

                  // =========================================
                  // 4. BOUTON DE DÉCONNEXION
                  // =========================================

                  SizedBox(
                    width: double.infinity,

                    child: OutlinedButton.icon(

                      onPressed: _deconnecter,

                      icon: const Icon(
                        Icons.logout,
                      ),

                      label: const Text(
                        "Se déconnecter",
                      ),

                      style: OutlinedButton.styleFrom(
                        foregroundColor: s.error,

                        side: BorderSide(
                          color: s.error,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  // Petit bloc : titre + valeur.
  Widget _info(
    BuildContext context,
    String titre,
    String valeur,
  ) {

    final s = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [

        Text(
          titre,

          style: StylesTexte.texte.copyWith(
            fontSize: 15,
            color: s.onSurfaceVariant,
          ),
        ),

        const SizedBox(height: 4),

        Text(
          valeur,

          style: StylesTexte.titreSection.copyWith(
            fontSize: 16,
          ),
        ),
      ],
    );
  }
}
