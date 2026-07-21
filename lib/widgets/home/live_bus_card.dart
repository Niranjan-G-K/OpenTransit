import 'package:flutter/material.dart';

class LiveBusCard extends StatelessWidget {
  final String busNumber;
  final String arrivalTime;
  final Color statusColor;

  const LiveBusCard({
    super.key,
    required this.busNumber,
    required this.arrivalTime,
    required this.statusColor,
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
        leading: CircleAvatar(
          backgroundColor: statusColor,
          child: const Icon(
            Icons.directions_bus,
            color: Colors.white,
          ),
        ),
        title: Text(
          busNumber,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        trailing: Text(
          arrivalTime,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}