import 'package:flutter/material.dart';

import '../pages/page_accueil.dart';
import '../pages/page_ajout.dart';
import '../pages/page_connexion.dart';
import '../pages/page_documents.dart';
import '../pages/page_inscription.dart';
import '../pages/page_modifier_profil.dart';
import '../pages/page_profil.dart';
import '../pages/page_recherche.dart';

abstract class Routeur {
  static const routeInscription = '/page-inscription';
  static const routeConnexion = '/page-connexion';
  static const routeAccueil = '/page-accueil';
  static const routeDocuments = '/page-documents';
  static const routeRecherche = '/page-recherche';
  static const routeAjout = '/page-ajout';
  static const routeProfil = '/page-profil';
  static const routeModifierProfil = '/page-modifier-profil';

  static final Map<String, WidgetBuilder> routes = {
    routeInscription: (context) => const PageInscription(),
    routeConnexion: (context) => const PageConnexion(),
    routeAccueil: (context) => const PageAccueil(),
    routeDocuments: (context) => const PageDocuments(),
    routeRecherche: (context) => const PageRecherche(),
    routeAjout: (context) => const PageAjout(),
    routeProfil: (context) => const PageProfil(),
    routeModifierProfil: (context) => const PageModifierProfil(),
  };
}