import 'package:flutter/material.dart';
import '../utils/styles_texte.dart';

// Ce qu'on affiche quand il n'y a rien à montrer :
// un rond avec une icône, un titre, une phrase et (en option) un bouton.
class EtatVide extends StatelessWidget {
  final IconData icone;
  final String titre;
  final String message;
  final String? texteBouton;
  final VoidCallback? onBouton;

  const EtatVide({
    super.key,
    required this.icone,
    required this.titre,
    required this.message,
    this.texteBouton,
    this.onBouton,
  });

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;
    final bool sombre = Theme.of(context).brightness == Brightness.dark;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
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
              child: Icon(icone, size: 44, color: s.primary),
            ),
            const SizedBox(height: 20),
            Text(titre, textAlign: TextAlign.center, style: StylesTexte.titreSection),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: StylesTexte.texte.copyWith(color: s.onSurfaceVariant),
            ),
            if (texteBouton != null) ...[
              const SizedBox(height: 16),
              OutlinedButton(onPressed: onBouton, child: Text(texteBouton!)),
            ],
          ],
        ),
      ),
    );
  }
}
