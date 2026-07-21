import 'package:flutter/material.dart';

class BusStopMarker extends StatelessWidget {
  final String stopName;
  final bool isCurrent;

  const BusStopMarker({
    super.key,
    required this.stopName,
    this.isCurrent = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(
          Icons.location_on,
          color: isCurrent ? Colors.green : Colors.red,
          size: 30,
        ),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 6,
            vertical: 2,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            stopName,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        )
      ],
    );
  }
}