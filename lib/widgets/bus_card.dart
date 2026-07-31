import 'package:flutter/material.dart';

import '../models/bus_model.dart';
import '../routes/app_routes.dart';

class BusCard extends StatelessWidget {
  final BusModel bus;
  final bool isFavorite;
  final VoidCallback onFavoritePressed;

  const BusCard({
    super.key,
    required this.bus,
    required this.isFavorite,
    required this.onFavoritePressed,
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
      margin: const EdgeInsets.only(bottom: 15),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    bus.busNumber,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text(
                  bus.eta,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  onPressed: onFavoritePressed,
                  icon: Icon(
                    isFavorite ? Icons.star : Icons.star_border,
                    color: Colors.amber,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            Text(
              bus.destination,
              style: const TextStyle(
                fontSize: 16,
              ),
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
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    AppRoutes.routeDetails,
                    arguments: bus,
                  );
                },
                child: const Text("View Details"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}