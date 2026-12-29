import 'package:flutter/material.dart';
import '../utils/theme_perso.dart';

// Le fond dégradé des pages (bleu très clair vers vert très clair,
// ou bleu nuit en mode sombre). On l'utilise comme "body" des pages.
class FondPage extends StatelessWidget {
  final Widget child;

  const FondPage({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final bool sombre = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: ThemePerso.degradeFond(sombre),
        ),
      ),
      child: child,
    );
  }
}
