import 'package:flutter/material.dart';
import '../utils/styles_texte.dart';
import 'champ_texte.dart';

// Une liste déroulante avec son titre au-dessus.
class ChampListe extends StatelessWidget {
  final String etiquette;
  final String indice;
  final String? valeur;
  final List<String> elements;
  final ValueChanged<String?> onChanged;
  final bool actif;

  const ChampListe({
    super.key,
    required this.etiquette,
    required this.indice,
    required this.valeur,
    required this.elements,
    required this.onChanged,
    this.actif = true,
  });

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;

    // Si la valeur n'est pas dans la liste, on n'affiche rien de choisi
    final String? valeurSure = elements.contains(valeur) ? valeur : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          etiquette,
          style: StylesTexte.texte.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        InputDecorator(
          decoration: decorationChamp(
            context,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              isExpanded: true,
              value: valeurSure,
              hint: Text(
                indice,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: s.onSurfaceVariant),
              ),
              icon: const Icon(Icons.keyboard_arrow_down),
              borderRadius: BorderRadius.circular(12),
              dropdownColor: s.surface,
              style: StylesTexte.texte.copyWith(fontSize: 16, color: s.onSurface),
              items: elements.map((e) {
                return DropdownMenuItem<String>(
                  value: e,
                  // Les noms longs sont coupés avec "…" au lieu de déborder
                  child: Text(e, maxLines: 1, overflow: TextOverflow.ellipsis),
                );
              }).toList(),
              // onChanged: null désactive la liste
              onChanged: actif ? onChanged : null,
            ),
          ),
        ),
      ],
    );
  }
}
