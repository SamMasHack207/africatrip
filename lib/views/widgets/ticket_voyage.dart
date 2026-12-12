import 'package:flutter/material.dart';
import 'ticket_info_item.dart';

// Widget réutilisable pour afficher le ticket de voyage complet
class TicketVoyageWidget extends StatelessWidget {
  final String departGrand;
  final String departPetit;
  final String arriveeGrand;
  final String arriveePetit;
  final String heureVoyage;
  final String dateVoyage;
  bool coco;
  TicketVoyageWidget({
    super.key,
    required this.departGrand,
    required this.departPetit,
    required this.arriveeGrand,
    required this.arriveePetit,
    required this.heureVoyage,
    required this.dateVoyage,
    this.coco = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFF3ECE0),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          // Nom de la compagnie en haut
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Text(
              'Citilank Airline',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),

          // Partie blanche du ticket
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              children: [
                // Ligne 1 : Lieu de départ -> Icône avion -> Lieu d'arrivée
                Padding(
                  padding: const EdgeInsets.all(18),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            departGrand,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            departPetit,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),

                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Row(
                            children: [
                              Expanded(
                                child: Container(
                                  height: 1,
                                  color: const Color(0xFFDDE5D5),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.all(6),
                                decoration: const BoxDecoration(
                                  color: Color(0xFF4C8F41),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.flight,
                                  color: Colors.white,
                                  size: 16,
                                ),
                              ),
                              Expanded(
                                child: Container(
                                  height: 1,
                                  color: const Color(0xFFDDE5D5),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            arriveeGrand,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            arriveePetit,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Ligne de séparation grise
                Container(height: 1, color: const Color(0xFFEEEEEE)),

                // Ligne 2 : Date et heure du voyage
                Padding(
                  padding: const EdgeInsets.all(18),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            dateVoyage,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            heureVoyage,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            'Mon, 5 Feb',
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                          SizedBox(height: 4),
                          Text(
                            '5:19 AM',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Ligne 3 : Bandeau vert du bas (Seats, Terminal, Gate)
                if (coco)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 14,
                    ),
                    decoration: const BoxDecoration(
                      color: Color(0xFF67B03F),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(24),
                        bottomRight: Radius.circular(24),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const TicketInfoItem(
                          titre: 'Seats',
                          valeur: '18B, 18C',
                        ),
                        Container(width: 1, height: 30, color: Colors.white24),
                        const TicketInfoItem(titre: 'Terminal', valeur: 'G32'),
                        Container(width: 1, height: 30, color: Colors.white24),
                        const TicketInfoItem(titre: 'Gate', valeur: '9'),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
