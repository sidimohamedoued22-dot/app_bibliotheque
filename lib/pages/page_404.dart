import 'package:flutter/material.dart';
import '../components/bouton_theme.dart';
import '../components/drawer_perso.dart';
import '../utils/routeur.dart';
import '../utils/styles_texte.dart';

class Page404 extends StatelessWidget {
  const Page404({super.key});

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;

    return Scaffold(
      // routeActuelle vide : aucune ligne du menu n'est mise en évidence
      drawer: const DrawerPerso(routeActuelle: ''),
      appBar: AppBar(
        title: const Text("Oups"),
        actions: const [BoutonTheme()],
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: s.primaryContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.help_outline, size: 44, color: s.primary),
            ),
            const SizedBox(height: 20),
            Text(
              "404",
              style: StylesTexte.titreSection.copyWith(
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Cette page n'existe pas",
              style: StylesTexte.texte.copyWith(fontSize: 16, color: s.onSurfaceVariant),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  Routeur.routeAccueil,
                  (predicate) => false,
                );
              },
              child: const Text("Retour à l'accueil"),
            ),
          ],
        ),
      ),
    );
  }
}
