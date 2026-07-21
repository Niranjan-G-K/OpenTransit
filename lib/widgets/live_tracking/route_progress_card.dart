import 'package:flutter/material.dart';
import '../../models/bus_model.dart';

class RouteProgressCard extends StatelessWidget {
  final BusModel bus;

  const RouteProgressCard({
    super.key,
    required this.bus,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Route Progress",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                const Icon(
                  Icons.location_on,
                  color: Colors.green,
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Text(
                    "Current Stop : ${bus.currentStop}",
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                const Icon(Icons.arrow_downward),

                const SizedBox(width: 12),

                Expanded(
                  child: Text(
                    "Next Stop : ${bus.nextStop}",
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                const Icon(
                  Icons.flag,
                  color: Colors.red,
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Text(
                    "Destination : ${bus.destination}",
                    style: const TextStyle(fontSize: 16),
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