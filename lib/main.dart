import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';
import 'pages/page_404.dart';
import 'services/auth_service.dart';
import 'services/stockage_service.dart';
import 'utils/routeur.dart';
import 'utils/session.dart';
import 'utils/theme_perso.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialisation de Firebase.
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Vérification de la session Firebase.
  if (AuthService.utilisateur != null) {
    try {
      // Récupération du profil depuis Firestore.
      final etudiant = await AuthService.chargerProfil();

      if (etudiant != null) {
        Session.etudiant = etudiant;

        // Synchronisation du profil local.
        await StockageService.sauverEtudiant(etudiant);
      }
    } catch (e) {
      // En cas d'erreur réseau, on ne considère pas
      // le profil local comme une preuve de connexion.
      debugPrint('Erreur de chargement du profil Firebase : $e');
    }
  }

  runApp(const MonApplicationRelais());
}

class MonApplicationRelais extends StatelessWidget {
  const MonApplicationRelais({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemePerso.modeActuel,
      builder: (context, mode, child) {
        return MaterialApp(
          title: 'Relais',
          debugShowCheckedModeBanner: false,

          // Accueil uniquement si le profil Firebase a été chargé.
          initialRoute: Session.etudiant != null
              ? Routeur.routeAccueil
              : Routeur.routeConnexion,

          routes: Routeur.routes,

          onUnknownRoute: (settings) {
            return MaterialPageRoute(
              builder: (context) => const Page404(),
            );
          },

          themeMode: mode,
          theme: ThemePerso.modeClair,
          darkTheme: ThemePerso.modeSombre,
        );
      },
    );
  }
}