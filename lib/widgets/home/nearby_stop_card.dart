import 'package:flutter/material.dart';

class NearbyStopCard extends StatelessWidget {
  final String stopName;
  final String distance;
  final String busesAvailable;

  const NearbyStopCard({
    super.key,
    required this.stopName,
    required this.distance,
    required this.busesAvailable,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: const CircleAvatar(
          child: Icon(Icons.location_on),
        ),
        title: Text(
          stopName,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text("$busesAvailable buses available"),
        trailing: Text(distance),
      ),
    );
  }
}