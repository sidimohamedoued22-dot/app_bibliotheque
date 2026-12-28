import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data/donnees_exemples.dart';
import '../models/document.dart';
import '../utils/couleurs_type.dart';
import '../utils/styles_texte.dart';
import 'message.dart';
import 'pastille.dart';

// Ouvre le lien d'un document (dans le navigateur ou l'application Drive)
Future<void> ouvrirDocument(BuildContext context, Document document) async {
  Message.afficher(context, "Ouverture du document…", icone: Icons.open_in_new);
  try {
    final bool ok = await launchUrl(
      Uri.parse(document.urlOuvrable),
      mode: LaunchMode.externalApplication,
    );
    if (!ok && context.mounted) {
      Message.erreur(context, "Impossible d'ouvrir ce lien");
    }
  } catch (e) {
    if (context.mounted) {
      Message.erreur(context, "Lien invalide");
    }
  }
}

// Une ligne de document, utilisée dans Documents, Recherche et Profil.
// avecPastilles = true : on montre matière / type / classe au lieu du lien.
class CarteDocument extends StatelessWidget {
  final Document document;
  final bool avecPastilles;

  const CarteDocument({
    super.key,
    required this.document,
    this.avecPastilles = false,
  });

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;
    final bool sombre = Theme.of(context).brightness == Brightness.dark;

    final Color fondType = CouleursType.fond(document.type, sombre);
    final Color texteType = CouleursType.texte(document.type, sombre);

    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      color: s.surface,
      surfaceTintColor: Colors.transparent,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: s.outline),
      ),
      child: InkWell(
        onTap: () => ouvrirDocument(context, document),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              // Icône colorée selon le type
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: fondType,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(Icons.description_outlined, color: texteType),
              ),
              const SizedBox(width: 14),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(document.titre, style: StylesTexte.titreCarte),
                    const SizedBox(height: 6),
                    if (avecPastilles)
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          Pastille(
                            texte: document.matiere,
                            fond: s.primaryContainer,
                            couleurTexte: s.onPrimaryContainer,
                          ),
                          Pastille(
                            texte: document.type,
                            fond: fondType,
                            couleurTexte: texteType,
                          ),
                          Pastille(
                            texte:
                                '${DonneesExemples.abregerFiliere(document.filiere)} ${document.niveau}',
                            fond: s.primaryContainer,
                            couleurTexte: s.onPrimaryContainer,
                          ),
                        ],
                      )
                    else
                      Text(
                        document.lienCourt,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: StylesTexte.detail.copyWith(color: s.onSurfaceVariant),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.open_in_new, size: 22),
            ],
          ),
        ),
      ),
    );
  }
}
