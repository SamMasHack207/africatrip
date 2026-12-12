import 'package:flutter/material.dart';

// Widget réutilisable simple pour afficher une information du billet (titre + valeur en blanc)
class TicketInfoItem extends StatelessWidget {
  final String titre;
  final String valeur;

  const TicketInfoItem({super.key, required this.titre, required this.valeur});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          titre,
          style: const TextStyle(fontSize: 12, color: Colors.white70),
        ),
        const SizedBox(height: 4),
        Text(
          valeur,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}
