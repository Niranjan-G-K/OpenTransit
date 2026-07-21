import 'package:flutter/material.dart';

import '../../models/bus_model.dart';
import '../../widgets/route_details/bus_info_card.dart';
import '../../widgets/route_details/route_header_card.dart';
import '../../widgets/route_details/route_timeline_card.dart';
import '../../widgets/route_details/start_tracking_button.dart';

class RouteDetailsScreen extends StatelessWidget {
  const RouteDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final BusModel bus =
        ModalRoute.of(context)!.settings.arguments as BusModel;

    return Scaffold(
      backgroundColor: const Color(0xffF7F9FC),

      appBar: AppBar(
        title: Text("Bus ${bus.busNumber}"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            RouteHeaderCard(bus: bus),

            const SizedBox(height: 20),

            RouteTimelineCard(bus: bus),

            const SizedBox(height: 20),

            BusInfoCard(bus: bus),

            const SizedBox(height: 25),

            StartTrackingButton(bus: bus),
          ],
        ),
      ),
    );
  }
}