import 'package:flutter/material.dart';

import '../../models/bus_model.dart';

class RouteHeaderCard extends StatelessWidget {
  final BusModel bus;

  const RouteHeaderCard({
    super.key,
    required this.bus,
  });

  Color getStatusColor() {
    switch (bus.seatStatus) {
      case "Seats Available":
        return Colors.green;

      case "Standing Only":
        return Colors.orange;

      case "Full":
        return Colors.red;

      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              bus.busNumber,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              bus.destination,
              style: const TextStyle(
                fontSize: 18,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                const Icon(
                  Icons.access_time,
                  color: Colors.blue,
                ),

                const SizedBox(width: 10),

                Text(
                  "ETA : ${bus.eta}",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            Row(
              children: [
                CircleAvatar(
                  radius: 7,
                  backgroundColor: getStatusColor(),
                ),

                const SizedBox(width: 10),

                Text(
                  bus.seatStatus,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: getStatusColor(),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}