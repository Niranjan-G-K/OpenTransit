import 'package:flutter/material.dart';
import '../models/route_model.dart';

class RouteTimeline extends StatelessWidget {
  final List<RouteStop> stops;
  final RouteStop? currentStop;
  final int Function(RouteStop) etaBuilder;

  const RouteTimeline({
    super.key,
    required this.stops,
    required this.currentStop,
    required this.etaBuilder,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: stops.length,
      itemBuilder: (context, index) {
        final stop = stops[index];

        bool reached = false;

        if (currentStop != null) {
          reached = stop.stopOrder <= currentStop!.stopOrder;
        }

        return ListTile(
          leading: Icon(
            reached
                ? Icons.check_circle
                : Icons.location_on,
            color: reached
                ? Colors.green
                : Colors.orange,
          ),
          title: Text(stop.stopName),
          subtitle: Text(
            reached
                ? "Arrived"
                : "ETA ${etaBuilder(stop)} min",
          ),
        );
      },
    );
  }
}