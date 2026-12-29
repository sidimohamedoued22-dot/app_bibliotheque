import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/stockage_service.dart';
import '../utils/routeur.dart';
import '../utils/session.dart';
import '../utils/styles_texte.dart';
import '../utils/theme_perso.dart';
import 'avatar_initiales.dart';
import 'message.dart';

// Le menu de gauche.
// routeActuelle sert à mettre en évidence la page où l'on se trouve.
class DrawerPerso extends StatelessWidget {
  final String routeActuelle;

  const DrawerPerso({super.key, required this.routeActuelle});

  // Une ligne du menu
  Widget _entree(
    BuildContext context, {
    required IconData icone,
    required String texte,
    required VoidCallback onTap,
    bool actif = false,
  }) {
    final s = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      child: ListTile(
        selected: actif,
        selectedTileColor: s.primaryContainer,
        selectedColor: s.onPrimaryContainer,
        iconColor: s.onSurface,
        textColor: s.onSurface,
        shape: const StadiumBorder(),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        leading: Icon(icone),
        title: Text(texte),
        titleTextStyle:
            StylesTexte.texte.copyWith(fontSize: 15, fontWeight: FontWeight.w600),
        onTap: onTap,
      ),
    );
  }

  // Va vers une page en effaçant l'historique (pas de retour)
  void _aller(BuildContext context, String route) {
    Navigator.pop(context); // ferme le menu
    if (route == routeActuelle) return;
    Navigator.pushNamedAndRemoveUntil(context, route, (predicate) => false);
  }

  // Déconnecte de Firebase, efface le profil local, puis retourne à la connexion
  Future<void> _deconnecter(BuildContext context) async {
    final navigateur = Navigator.of(context);
    try {
      await AuthService.deconnecter();
      await StockageService.supprimerEtudiant();
      Session.etudiant = null;
      navigateur.pushNamedAndRemoveUntil(
        Routeur.routeConnexion,
        (route) => false,
      );
    } catch (e) {
      if (!context.mounted) return;
      Message.erreur(context, 'Erreur lors de la déconnexion : $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final etudiant = Session.etudiant;
    final bool sombre = Theme.of(context).brightness == Brightness.dark;

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // En-tête dégradé avec le profil
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: ThemePerso.degradeBarre(sombre),
              ),
            ),
            padding: EdgeInsets.fromLTRB(
              20,
              MediaQuery.of(context).padding.top + 28,
              20,
              24,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AvatarInitiales(initiales: etudiant?.initiales ?? 'R'),
                const SizedBox(height: 14),
                Text(
                  etudiant?.nomComplet ?? 'Relais',
                  style: StylesTexte.titreSection.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 20,
                  ),
                ),
                if (etudiant != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    etudiant.classe,
                    style: StylesTexte.texte.copyWith(color: Colors.white, fontSize: 15),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 12),

          _entree(
            context,
            icone: Icons.home_outlined,
            texte: "Accueil",
            actif: routeActuelle == Routeur.routeAccueil,
            onTap: () => _aller(context, Routeur.routeAccueil),
          ),
          _entree(
            context,
            icone: Icons.search,
            texte: "Rechercher",
            actif: routeActuelle == Routeur.routeRecherche,
            onTap: () => _aller(context, Routeur.routeRecherche),
          ),
          _entree(
            context,
            icone: Icons.add,
            texte: "Ajouter un document",
            actif: routeActuelle == Routeur.routeAjout,
            onTap: () => _aller(context, Routeur.routeAjout),
          ),
          _entree(
            context,
            icone: Icons.person_outline,
            texte: "Mon profil",
            actif: routeActuelle == Routeur.routeProfil,
            onTap: () => _aller(context, Routeur.routeProfil),
          ),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Divider(),
          ),

          _entree(
            context,
            icone: Icons.logout,
            texte: "Se déconnecter",
            onTap: () => _deconnecter(context),
          ),
        ],
      ),
    );
  }
}
