import 'package:flutter/material.dart';

import '../../models/bus_model.dart';

class RouteTimelineCard extends StatelessWidget {
  final BusModel bus;

  const RouteTimelineCard({
    super.key,
    required this.bus,
  });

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
            const Text(
              "Route",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            ...List.generate(
              bus.stops.length,
              (index) {
                final stop = bus.stops[index];

                Color color;

                if (index == 0) {
                  color = Colors.green;
                } else if (index == bus.stops.length - 1) {
                  color = Colors.red;
                } else {
                  color = Colors.grey;
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 15),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        children: [
                          CircleAvatar(
                            radius: 7,
                            backgroundColor: color,
                          ),

                          if (index != bus.stops.length - 1)
                            Container(
                              width: 2,
                              height: 30,
                              color: Colors.grey.shade300,
                            ),
                        ],
                      ),

                      const SizedBox(width: 15),

                      Expanded(
                        child: Text(
                          stop,
                          style: const TextStyle(
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}