import 'package:flutter/material.dart';

// Les fines lignes ondulées en décoration (haut de l'accueil, cartes de matières).
// À placer dans un Stack, derrière le contenu.
class Vagues extends StatelessWidget {
  final Color couleur;

  const Vagues({super.key, this.couleur = const Color(0x2EFFFFFF)});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: CustomPaint(painter: _VaguesPainter(couleur)),
    );
  }
}

// CustomPainter = on dessine nous-mêmes avec un "canvas".
class _VaguesPainter extends CustomPainter {
  final Color couleur;

  _VaguesPainter(this.couleur);

  @override
  void paint(Canvas canvas, Size size) {
    final Paint crayon = Paint()
      ..color = couleur
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    // 4 courbes presque parallèles, décalées de 6 pixels
    for (int i = 0; i < 4; i++) {
      final double decalage = i * 6.0;
      final Path chemin = Path()
        ..moveTo(0, size.height * 0.75 + decalage)
        ..cubicTo(
          size.width * 0.25, size.height * 0.35 + decalage,
          size.width * 0.55, size.height * 1.05 + decalage,
          size.width, size.height * 0.5 + decalage,
        );
      canvas.drawPath(chemin, crayon);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter ancien) => false;
}
