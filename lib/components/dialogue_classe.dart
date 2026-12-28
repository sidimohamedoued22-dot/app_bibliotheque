import 'package:flutter/material.dart';
import '../data/donnees_exemples.dart';
import '../utils/styles_texte.dart';
import 'champ_liste.dart';

// Ouvre la fenêtre pour choisir une filière et un niveau.
// Renvoie {'filiere': ..., 'niveau': ...} ou null si on annule.
Future<Map<String, String>?> choisirClasse(
  BuildContext context, {
  required String titre,
  required String filiere,
  required String niveau,
}) {
  return showDialog<Map<String, String>>(
    context: context,
    builder: (context) {
      return DialogueClasse(titre: titre, filiere: filiere, niveau: niveau);
    },
  );
}

class DialogueClasse extends StatefulWidget {
  final String titre;
  final String filiere;
  final String niveau;

  const DialogueClasse({
    super.key,
    required this.titre,
    required this.filiere,
    required this.niveau,
  });

  @override
  State<DialogueClasse> createState() => _DialogueClasseState();
}

class _DialogueClasseState extends State<DialogueClasse> {
  String? filiere;
  String? niveau;

  @override
  void initState() {
    super.initState();
    filiere = widget.filiere;
    niveau = widget.niveau;
  }

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;

    return AlertDialog(
      backgroundColor: s.surface,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text(widget.titre, style: StylesTexte.titreSection),
      content: SizedBox(
        width: double.maxFinite,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ChampListe(
              etiquette: "Filière",
              indice: "Choisir la filière",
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
              indice: "Choisir le niveau",
              valeur: niveau,
              elements: DonneesExemples.niveaux,
              onChanged: (valeur) {
                setState(() {
                  niveau = valeur;
                });
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Annuler"),
        ),
        TextButton(
          onPressed: (filiere == null || niveau == null)
              ? null
              : () {
                  Navigator.pop(context, {'filiere': filiere!, 'niveau': niveau!});
                },
          child: const Text("Valider"),
        ),
      ],
    );
  }
}
