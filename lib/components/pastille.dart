import 'package:flutter/material.dart';
import '../utils/styles_texte.dart';

// Une petite étiquette arrondie (matière, type, classe).
class Pastille extends StatelessWidget {
  final String texte;
  final Color fond;
  final Color couleurTexte;

  const Pastille({
    super.key,
    required this.texte,
    required this.fond,
    required this.couleurTexte,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: fond,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        texte,
        style: StylesTexte.detail.copyWith(
          fontWeight: FontWeight.w600,
          color: couleurTexte,
        ),
      ),
    );
  }
}
