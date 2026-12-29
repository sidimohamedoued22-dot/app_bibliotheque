import 'package:flutter/material.dart';
import '../utils/styles_texte.dart';
import '../utils/theme_perso.dart';

// Le bouton principal du design : dégradé marine -> bleu avec une ombre.
// onPressed: null = bouton grisé.
class BoutonDegrade extends StatelessWidget {
  final String texte;
  final VoidCallback? onPressed;
  final bool pleineLargeur;

  const BoutonDegrade({
    super.key,
    required this.texte,
    required this.onPressed,
    this.pleineLargeur = true,
  });

  @override
  Widget build(BuildContext context) {
    final bool actif = onPressed != null;
    final bool sombre = Theme.of(context).brightness == Brightness.dark;
    final BorderRadius rayon = BorderRadius.circular(14);

    return Container(
      width: pleineLargeur ? double.infinity : null,
      height: 52,
      decoration: BoxDecoration(
        gradient: actif ? const LinearGradient(colors: ThemePerso.degradeBouton) : null,
        color: actif ? null : (sombre ? const Color(0xFF2B3260) : const Color(0xFFD8DCE8)),
        borderRadius: rayon,
        boxShadow: actif
            ? [
                BoxShadow(
                  color: sombre ? const Color(0x401C75BC) : const Color(0x4D1F2A6D),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ]
            : [],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: rayon,
          onTap: onPressed,
          child: Row(
            mainAxisSize: pleineLargeur ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Text(
                  texte,
                  style: StylesTexte.texte.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: actif
                        ? Colors.white
                        : (sombre ? const Color(0xFF9CA3C4) : const Color(0xFF6B7280)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Le bouton rond "+" des pages (même dégradé).
class FabDegrade extends StatelessWidget {
  final VoidCallback onPressed;
  final String tooltip;

  const FabDegrade({super.key, required this.onPressed, this.tooltip = "Ajouter"});

  @override
  Widget build(BuildContext context) {
    final BorderRadius rayon = BorderRadius.circular(18);

    return Tooltip(
      message: tooltip,
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: ThemePerso.degradeBouton,
          ),
          borderRadius: rayon,
          boxShadow: const [
            BoxShadow(color: Color(0x591F2A6D), blurRadius: 16, offset: Offset(0, 6)),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: rayon,
            onTap: onPressed,
            child: const Icon(Icons.add, color: Colors.white, size: 30),
          ),
        ),
      ),
    );
  }
}
