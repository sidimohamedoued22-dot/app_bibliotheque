import 'package:flutter/material.dart';
import '../utils/styles_texte.dart';

// Le style des champs du design : fond de carte,
// coins de 12 px, bordure fine.
InputDecoration decorationChamp(
  BuildContext context, {
  String? indice,
  String? erreur,
  EdgeInsets contentPadding =
      const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
}) {
  final s = Theme.of(context).colorScheme;

  OutlineInputBorder bordure(Color couleur, [double epaisseur = 1]) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: couleur, width: epaisseur),
    );
  }

  return InputDecoration(
    hintText: indice,
    hintStyle: TextStyle(color: s.onSurfaceVariant),
    errorText: erreur,
    filled: true,
    fillColor: s.surface,
    contentPadding: contentPadding,
    border: bordure(s.outline),
    enabledBorder: bordure(s.outline),
    focusedBorder: bordure(s.primary, 2),
    errorBorder: bordure(s.error, 2),
    focusedErrorBorder: bordure(s.error, 2),
  );
}

// Un champ de texte avec son titre au-dessus.
class ChampTexte extends StatelessWidget {
  final String etiquette;
  final String? indice;
  final TextEditingController controller;
  final String? erreur;
  final ValueChanged<String>? onChanged;
  final TextInputType? clavier;
  final TextCapitalization majuscules;

  // Nouveau : permet de masquer un mot de passe.
  final bool masquerTexte;

  // Le texte est affiché mais ne peut pas être modifié.
  final bool lectureSeule;

  const ChampTexte({
    super.key,
    required this.etiquette,
    required this.controller,
    this.indice,
    this.erreur,
    this.onChanged,
    this.clavier,
    this.majuscules = TextCapitalization.none,
    this.masquerTexte = false,
    this.lectureSeule = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          etiquette,
          style: StylesTexte.texte.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          readOnly: lectureSeule,
          onChanged: onChanged,
          keyboardType: clavier,
          textCapitalization: majuscules,

          // Masque les caractères lorsque masquerTexte est true.
          obscureText: masquerTexte,

          // Désactive les suggestions pour les mots de passe.
          autocorrect: !masquerTexte,
          enableSuggestions: !masquerTexte,

          style: StylesTexte.texte.copyWith(fontSize: 16),
          decoration: decorationChamp(
            context,
            indice: indice,
            erreur: erreur,
          ),
        ),
      ],
    );
  }
}