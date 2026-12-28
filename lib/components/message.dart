import 'package:flutter/material.dart';

// Petits messages affichés en bas de l'écran (comme dans le design).
abstract class Message {
  static void afficher(
    BuildContext context,
    String texte, {
    IconData icone = Icons.info_outline,
    Color? couleurIcone,
  }) {
    final messager = ScaffoldMessenger.of(context);
    messager.hideCurrentSnackBar();
    messager.showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              icone,
              color: couleurIcone ?? Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(width: 14),
            Expanded(child: Text(texte)),
          ],
        ),
      ),
    );
  }

  // Message de réussite (coche verte)
  static void succes(BuildContext context, String texte) {
    final bool sombre = Theme.of(context).brightness == Brightness.dark;
    afficher(
      context,
      texte,
      icone: Icons.check,
      couleurIcone: sombre ? const Color(0xFF4ADE80) : const Color(0xFF16A34A),
    );
  }

  // Message d'erreur (triangle rouge)
  static void erreur(BuildContext context, String texte) {
    afficher(
      context,
      texte,
      icone: Icons.warning_amber_rounded,
      couleurIcone: Theme.of(context).colorScheme.error,
    );
  }
}
