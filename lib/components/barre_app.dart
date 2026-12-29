import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../utils/theme_perso.dart';
import 'bouton_theme.dart';

// La barre du haut du design : dégradé bleu et coins arrondis en bas.
// Utilisation : appBar: barreApp(context, titre: "Recherche")
AppBar barreApp(
  BuildContext context, {
  required String titre,
  List<Widget> actions = const [BoutonTheme()],
}) {
  final bool sombre = Theme.of(context).brightness == Brightness.dark;

  return AppBar(
    title: Text(titre),
    actions: actions,
    // Icônes blanches dans la barre d'état du téléphone
    systemOverlayStyle: SystemUiOverlayStyle.light,
    // Le dégradé est dessiné derrière le titre
    flexibleSpace: Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: ThemePerso.degradeBarre(sombre),
        ),
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(28)),
      ),
    ),
  );
}
