import 'package:africatrip/views/widgets/green_band.dart';
import 'package:africatrip/views/widgets/passenger_widget.dart';
import 'package:africatrip/views/widgets/ticket_voyage.dart';
import 'package:africatrip/views/widgets/titre_widget.dart';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class BoardingScreen extends StatefulWidget {
  const BoardingScreen({super.key});

  @override
  State<BoardingScreen> createState() => _BoardingScreenState();
}

class _BoardingScreenState extends State<BoardingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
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
              const SizedBox(height: 10),
              PassengerWidget(passenger: "Budiarti Rohman", dt: "17 Mars 2026"),
              // QR code
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 22),
                child: QrImageView(
                  data: "ce que je veux",
                  version: QrVersions.auto,
                  size: 170,
                ),
              ),
              Green_band_widget(),
            ],
          ),
        ),
      ),
    );
  }
}
