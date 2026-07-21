import 'package:flutter/material.dart';

import '../../models/bus_model.dart';

class BusInfoCard extends StatelessWidget {
  final BusModel bus;

  const BusInfoCard({
    super.key,
    required this.bus,
  });

  Widget buildInfoRow(
    IconData icon,
    String title,
    String value,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(
            icon,
            color: Colors.blue,
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 16,
              ),
            ),
          ),

          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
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
          children: [
            buildInfoRow(
              Icons.currency_rupee,
              "Fare",
              "₹${bus.fare.toStringAsFixed(0)}",
            ),

            const Divider(),

            buildInfoRow(
              Icons.schedule,
              "Frequency",
              bus.frequency,
            ),

            const Divider(),

            buildInfoRow(
              Icons.wb_sunny,
              "First Bus",
              bus.firstBus,
            ),

            const Divider(),

            buildInfoRow(
              Icons.nightlight_round,
              "Last Bus",
              bus.lastBus,
            ),
          ],
        ),
      ),
    );
  }
}