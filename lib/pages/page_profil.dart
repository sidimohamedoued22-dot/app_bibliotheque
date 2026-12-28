import 'package:flutter/material.dart';
import '../components/bouton_theme.dart';
import '../components/carte_document.dart';
import '../components/dialogue_classe.dart';
import '../components/drawer_perso.dart';
import '../data/donnees_exemples.dart';
import '../models/document.dart';
import '../services/stockage_service.dart';
import '../utils/routeur.dart';
import '../utils/session.dart';
import '../utils/styles_texte.dart';
import '../utils/theme_perso.dart';

class PageProfil extends StatefulWidget {
  const PageProfil({super.key});

  @override
  State<PageProfil> createState() => _PageProfilState();
}

class _PageProfilState extends State<PageProfil> {
  // Ouvre la fenêtre pour changer de filière / niveau
  Future<void> _modifierClasse() async {
    final etudiant = Session.etudiant;
    if (etudiant == null) return;

    final choix = await choisirClasse(
      context,
      titre: "Modifier ma classe",
      filiere: etudiant.filiere,
      niveau: etudiant.niveau,
    );
    if (choix == null || !mounted) return;

    final modifie = etudiant.avecClasse(choix['filiere']!, choix['niveau']!);
    setState(() {
      Session.etudiant = modifie;
    });
    StockageService.sauverEtudiant(modifie);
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
    final etudiant = Session.etudiant;

    // Les documents ajoutés par cet étudiant
    final List<Document> mesDocuments = DonneesExemples.documents
        .where((d) => d.auteur != null && d.auteur == etudiant?.email)
        .toList();

    return Scaffold(
      drawer: const DrawerPerso(routeActuelle: Routeur.routeProfil),
      appBar: AppBar(
        title: const Text("Mon profil"),
        actions: const [BoutonTheme()],
      ),
      body: etudiant == null
          ? const SizedBox()
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                // Rond avec les initiales + nom + email
                Row(
                  children: [
                    CircleAvatar(
                      radius: 35,
                      backgroundColor: ThemePerso.ambre,
                      child: Text(
                        etudiant.initiales,
                        style: StylesTexte.titreEcran.copyWith(
                          fontSize: 26,
                          color: const Color(0xFF1F2937),
                        ),
                      ),
                    ),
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
                Card(
                  elevation: 0,
                  margin: EdgeInsets.zero,
                  color: s.surface,
                  surfaceTintColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(color: s.outline),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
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
                            onPressed: _modifierClasse,
                            child: const Text("Modifier ma classe"),
                          ),
                        ),
                      ],
                    ),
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
                  for (final doc in mesDocuments) CarteDocument(document: doc),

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
