import 'package:flutter/material.dart';

class PassengerWidget extends StatelessWidget {
  final String passenger;
  final String dt;
  const PassengerWidget({super.key, required this.passenger, required this.dt});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Passenger", style: TextStyle(color: Colors.grey)),
              Text("Date", style: TextStyle(color: Colors.grey)),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(passenger, style: TextStyle(fontWeight: FontWeight.bold)),
              Text(dt, style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }
}
