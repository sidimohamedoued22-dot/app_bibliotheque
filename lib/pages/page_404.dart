import 'package:flutter/material.dart';
import '../components/barre_app.dart';
import '../components/bouton_degrade.dart';
import '../components/drawer_perso.dart';
import '../components/fond_page.dart';
import '../utils/routeur.dart';
import '../utils/styles_texte.dart';

class Page404 extends StatelessWidget {
  const Page404({super.key});

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;
    final bool sombre = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      // routeActuelle vide : aucune ligne du menu n'est mise en évidence
      drawer: const DrawerPerso(routeActuelle: ''),
      appBar: barreApp(context, titre: "Oups"),
      body: FondPage(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: sombre
                        ? const [Color(0xFF1C2C5A), Color(0xFF22402A)]
                        : const [Color(0xFFE3EEFB), Color(0xFFE9F5DA)],
                  ),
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
                style: StylesTexte.texte.copyWith(
                  fontSize: 16,
                  color: s.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 20),
              BoutonDegrade(
                texte: "Retour à l'accueil",
                pleineLargeur: false,
                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    Routeur.routeAccueil,
                    (predicate) => false,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
