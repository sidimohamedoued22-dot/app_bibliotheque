import 'package:flutter/material.dart';
import '../utils/styles_texte.dart';
import '../utils/theme_perso.dart';

// Le rond dégradé (vert -> cyan) avec les initiales de l'étudiant.
class AvatarInitiales extends StatelessWidget {
  final String initiales;
  final double rayon;

  const AvatarInitiales({super.key, required this.initiales, this.rayon = 26});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: rayon * 2,
      height: rayon * 2,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFC1EC8E), Color(0xFF7FD9E8)],
        ),
      ),
      child: Text(
        initiales,
        style: StylesTexte.titreSection.copyWith(
          fontSize: rayon * 0.72,
          fontWeight: FontWeight.w700,
          color: ThemePerso.marine,
        ),
      ),
    );
  }
}
