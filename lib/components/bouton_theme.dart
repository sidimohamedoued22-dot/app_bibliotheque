import 'package:flutter/material.dart';
import '../utils/theme_perso.dart';

// Bouton lune / soleil pour passer du mode clair au mode sombre.
// couleur : à donner quand le bouton n'est pas dans une AppBar.
class BoutonTheme extends StatelessWidget {
  final Color? couleur;

  const BoutonTheme({super.key, this.couleur});

  @override
  Widget build(BuildContext context) {
    final bool estSombre = Theme.of(context).brightness == Brightness.dark;

    return IconButton(
      color: couleur,
      tooltip: estSombre ? "Passer en mode clair" : "Passer en mode sombre",
      // Mode clair -> on voit la lune. Mode sombre -> on voit le soleil.
      icon: Icon(estSombre ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
      onPressed: () {
        if (estSombre) {
          ThemePerso.modeActuel.value = ThemeMode.light;
        } else {
          ThemePerso.modeActuel.value = ThemeMode.dark;
        }
      },
    );
  }
}
