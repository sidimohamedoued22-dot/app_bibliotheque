import 'package:flutter/material.dart';
import '../utils/theme_perso.dart';

// Bouton lune / soleil pour passer du mode clair au mode sombre.
class BoutonTheme extends StatelessWidget {
  const BoutonTheme({super.key});

  @override
  Widget build(BuildContext context) {
    final bool estSombre = Theme.of(context).brightness == Brightness.dark;

    return IconButton(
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
