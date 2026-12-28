import 'package:flutter/material.dart';
import '../utils/theme_perso.dart';

// Le logo de Relais dessiné avec des formes simples :
// un carré indigo, un carré turquoise, un document blanc et une flèche ambre.
class LogoRelais extends StatelessWidget {
  final double taille;

  const LogoRelais({super.key, this.taille = 64});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: taille,
      height: taille,
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              color: ThemePerso.indigo,
              borderRadius: BorderRadius.circular(taille * 0.28),
            ),
          ),
          Positioned(
            left: taille * 0.16,
            top: taille * 0.16,
            child: Container(
              width: taille * 0.36,
              height: taille * 0.36,
              decoration: BoxDecoration(
                color: const Color(0xFF2DD4BF),
                borderRadius: BorderRadius.circular(taille * 0.1),
              ),
            ),
          ),
          Positioned(
            left: taille * 0.34,
            top: taille * 0.34,
            child: Container(
              width: taille * 0.5,
              height: taille * 0.5,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(taille * 0.1),
              ),
              child: Icon(
                Icons.arrow_forward,
                color: ThemePerso.ambre,
                size: taille * 0.32,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
