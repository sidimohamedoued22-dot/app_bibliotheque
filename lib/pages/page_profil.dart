import 'package:flutter/material.dart';
import '../components/avatar_initiales.dart';
import '../components/barre_app.dart';
import '../components/carte_document.dart';
import '../components/drawer_perso.dart';
import '../components/fond_page.dart';
import '../components/message.dart';
import '../data/donnees_exemples.dart';
import '../models/document.dart';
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
  // Ouvre la page de modification, puis rafraîchit le profil au retour
  void _modifierProfil() {
    Navigator.pushNamed(context, Routeur.routeModifierProfil).then((valeur) {
      setState(() {});
    });
  }

  // Demande confirmation, puis supprime le document
  Future<void> _supprimer(Document document) async {
    final s = Theme.of(context).colorScheme;

    final bool? confirme = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: s.surface,
          surfaceTintColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text("Supprimer ce document ?", style: StylesTexte.titreSection),
          content: Text(
            "« ${document.titre} » sera retiré de l'application.",
            style: StylesTexte.texte,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text("Annuler"),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              style: TextButton.styleFrom(foregroundColor: s.error),
              child: const Text("Supprimer"),
            ),
          ],
        );
      },
    );

    // Pendant que la fenêtre était ouverte, la page a pu être fermée
    if (confirme != true || !mounted) return;

    setState(() {
      DonneesExemples.documents.remove(document);
    });
    StockageService.sauverDocuments();
    Message.succes(context, "Document supprimé");
  }

  void _deconnecter() {
    Session.etudiant = null;
    StockageService.supprimerEtudiant();
    Navigator.pushNamedAndRemoveUntil(
      context,
      Routeur.routeInscription,
      (predicate) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;
    final bool sombre = Theme.of(context).brightness == Brightness.dark;
    final etudiant = Session.etudiant;

    // Les documents ajoutés par cet étudiant
    final List<Document> mesDocuments = DonneesExemples.documents
        .where((d) => d.auteur != null && d.auteur == etudiant?.email)
        .toList();

    return Scaffold(
      drawer: const DrawerPerso(routeActuelle: Routeur.routeProfil),
      appBar: barreApp(context, titre: "Mon profil"),
      body: FondPage(
        child: etudiant == null
            ? const SizedBox()
            : ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  // Rond avec les initiales + nom + email
                  Row(
                    children: [
                      AvatarInitiales(initiales: etudiant.initiales, rayon: 35),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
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

                  // Carte avec la filière, le niveau et le bouton de modification
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: s.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: s.outline),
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
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: _info(context, "Filière", etudiant.filiere),
                            ),
                            Expanded(
                              child: _info(
                                context,
                                "Niveau",
                                DonneesExemples.nomNiveau(etudiant.niveau),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton(
                            onPressed: _modifierProfil,
                            child: const Text("Modifier mon profil"),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  Text("Mes documents ajoutés", style: StylesTexte.titreSection),
                  const SizedBox(height: 12),

                  if (mesDocuments.isEmpty)
                    Text(
                      "Tu n'as encore rien ajouté.",
                      style: StylesTexte.texte.copyWith(color: s.onSurfaceVariant),
                    )
                  else
                    for (final doc in mesDocuments)
                      CarteDocument(
                        document: doc,
                        // La corbeille : un clic demande confirmation
                        onSupprimer: () => _supprimer(doc),
                      ),

                  const SizedBox(height: 12),

                  // Bouton rouge
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: _deconnecter,
                      icon: const Icon(Icons.logout),
                      label: const Text("Se déconnecter"),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: s.error,
                        side: BorderSide(color: s.error),
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  // Un petit bloc "titre + valeur"
  Widget _info(BuildContext context, String titre, String valeur) {
    final s = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          titre,
          style: StylesTexte.texte.copyWith(fontSize: 15, color: s.onSurfaceVariant),
        ),
        const SizedBox(height: 4),
        Text(valeur, style: StylesTexte.titreSection.copyWith(fontSize: 16)),
      ],
    );
  }
}
