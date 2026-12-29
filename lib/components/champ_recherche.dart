import 'package:flutter/material.dart';
import '../utils/styles_texte.dart';

// La grande barre de recherche arrondie (coins de 30 px).
// Avec lectureSeule = true, c'est juste un bouton qui ressemble à un champ.
class ChampRecherche extends StatelessWidget {
  final String indice;
  final bool lectureSeule;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;

  const ChampRecherche({
    super.key,
    required this.indice,
    this.lectureSeule = false,
    this.onTap,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;
    final bool sombre = Theme.of(context).brightness == Brightness.dark;

    OutlineInputBorder bordure(Color couleur, [double epaisseur = 1]) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: BorderSide(color: couleur, width: epaisseur),
      );
    }

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        // Une ombre douce en mode clair seulement
        boxShadow: sombre
            ? []
            : const [
                BoxShadow(
                  color: Color(0x241F2A6D),
                  blurRadius: 18,
                  offset: Offset(0, 6),
                ),
              ],
      ),
      child: TextField(
        readOnly: lectureSeule,
        showCursor: !lectureSeule,
        onTap: onTap,
        onChanged: onChanged,
        style: StylesTexte.texte.copyWith(fontSize: 16),
        decoration: InputDecoration(
          hintText: indice,
          hintStyle: TextStyle(color: s.onSurfaceVariant),
          prefixIcon: Icon(Icons.search, color: s.onSurface),
          filled: true,
          fillColor: s.surface,
          contentPadding: const EdgeInsets.symmetric(vertical: 16),
          border: bordure(s.outline),
          enabledBorder: bordure(s.outline),
          focusedBorder: bordure(s.primary, 2),
        ),
      ),
    );
  }
}
