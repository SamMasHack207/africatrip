import 'package:flutter/material.dart';

class PassengerWidget extends StatelessWidget {
  final String passenger;
  final String dt;
  const PassengerWidget({super.key, required this.passenger, required this.dt});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(children: [Text("Date"), Text(dt)]),
          Column(children: [Text("Passenger"), Text(passenger)]),
        ],
      ),
    );
  }
}
