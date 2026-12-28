import 'package:flutter/material.dart';
import 'pages/page_404.dart';
import 'services/stockage_service.dart';
import 'utils/routeur.dart';
import 'utils/session.dart';
import 'utils/theme_perso.dart';

// main est "async" car on attend de relire le profil enregistré
// sur le téléphone avant de lancer l'application.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StockageService.charger();
  runApp(const MonApplicationRelais());
}

class MonApplicationRelais extends StatelessWidget {
  const MonApplicationRelais({super.key});

  @override
  Widget build(BuildContext context) {
    // ValueListenableBuilder reconstruit l'application dès que
    // le mode (clair / sombre) change.
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemePerso.modeActuel,
      builder: (context, mode, child) {
        return MaterialApp(
          title: 'Relais',
          debugShowCheckedModeBanner: false,

          // Pas encore de profil -> Inscription, sinon Accueil
          initialRoute: Session.etudiant == null
              ? Routeur.routeInscription
              : Routeur.routeAccueil,
          routes: Routeur.routes,

          // Route qui n'existe pas -> page 404
          onUnknownRoute: (settings) {
            return MaterialPageRoute(builder: (context) => const Page404());
          },

          themeMode: mode,
          theme: ThemePerso.modeClair,
          darkTheme: ThemePerso.modeSombre,
        );
      },
    );
  }
}
