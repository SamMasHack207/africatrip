import 'package:africatrip/views/widgets/ticket_voyage.dart';
import 'package:africatrip/views/widgets/titre_widget.dart';
import 'package:flutter/material.dart';

class BoardingScreen extends StatefulWidget {
  const BoardingScreen({super.key});

  @override
  State<BoardingScreen> createState() => _BoardingScreenState();
}

class _BoardingScreenState extends State<BoardingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Titre(
            iconeGauche: Icons.close_outlined,
            texte: "Boarding Pass",
            iconeDroite: Icons.download,
          ),
          TicketVoyageWidget(
            departGrand: "USA",
            departPetit: "Chicago",
            arriveeGrand: "IDN",
            arriveePetit: "Jakarta",
            heureVoyage: "4:30 PM",
            dateVoyage: "Sun, 5 Feb",
            coco: false,
          ),
        ],
      ),
    );
  }
}
