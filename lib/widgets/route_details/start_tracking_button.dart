import 'package:flutter/material.dart';

import '../../models/bus_model.dart';
import '../../routes/app_routes.dart';

class StartTrackingButton extends StatelessWidget {
  final BusModel bus;

  const StartTrackingButton({
    super.key,
    required this.bus,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        icon: const Icon(Icons.location_on),
        label: const Text(
          "Start Live Tracking",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        onPressed: () {
          Navigator.pushNamed(
            context,
            AppRoutes.liveTracking,
            arguments: bus,
          );
        },
      ),
    );
  }
}