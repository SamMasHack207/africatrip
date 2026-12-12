import 'package:flutter/material.dart';

// Widget réutilisable "Titre" : une icône à gauche, un texte au centre, une icône à droite
class Titre extends StatelessWidget {
  final IconData iconeGauche;
  final String texte;
  final IconData iconeDroite;
  final VoidCallback? onTapGauche;
  final VoidCallback? onTapDroite;

  const Titre({
    super.key,
    required this.iconeGauche,
    required this.texte,
    required this.iconeDroite,
    this.onTapGauche,
    this.onTapDroite,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Icône à gauche dans un cercle blanc
        GestureDetector(
          onTap: onTapGauche,
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(iconeGauche, size: 20, color: Colors.black87),
          ),
        ),

        // Texte au centre
        Text(
          texte,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),

        // Icône à droite dans un cercle blanc
        GestureDetector(
          onTap: onTapDroite,
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(iconeDroite, size: 20, color: Colors.black87),
          ),
        ),
      ],
    );
  }
}
