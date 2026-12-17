import 'package:africatrip/views/widgets/ticket_info_item.dart';
import 'package:flutter/material.dart';

class Green_band_widget extends StatelessWidget {
  const Green_band_widget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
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
          const TicketInfoItem(titre: 'Seats', valeur: '18B, 18C'),
          Container(width: 1, height: 30, color: Colors.white24),
          const TicketInfoItem(titre: 'Terminal', valeur: 'G32'),
          Container(width: 1, height: 30, color: Colors.white24),
          const TicketInfoItem(titre: 'Gate', valeur: '9'),
        ],
      ),
    );
  }
}
