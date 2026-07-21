import 'package:flutter/material.dart';

class CrowdStatusCard extends StatelessWidget {
  final String status;
  final VoidCallback? onSeatsAvailable;
  final VoidCallback? onStandingOnly;
  final VoidCallback? onFull;

  const CrowdStatusCard({
    super.key,
    required this.status,
    this.onSeatsAvailable,
    this.onStandingOnly,
    this.onFull,
  });

  Color getStatusColor() {
    switch (status) {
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

  IconData getStatusIcon() {
    switch (status) {
      case "Seats Available":
        return Icons.event_seat;
      case "Standing Only":
        return Icons.people;
      case "Full":
        return Icons.warning;
      default:
        return Icons.help;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor:
                      getStatusColor().withOpacity(0.15),
                  child: Icon(
                    getStatusIcon(),
                    color: getStatusColor(),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Crowd Status",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 6),
                      AnimatedSwitcher(
                        duration:
                            const Duration(milliseconds: 300),
                        child: Text(
                          status,
                          key: ValueKey(status),
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: getStatusColor(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            const Divider(),

            const SizedBox(height: 10),

            const Text(
              "Report Crowd",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                ElevatedButton.icon(
                  onPressed: onSeatsAvailable,
                  icon: const Icon(Icons.event_seat),
                  label: const Text("Seats"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: onStandingOnly,
                  icon: const Icon(Icons.people),
                  label: const Text("Standing"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: onFull,
                  icon: const Icon(Icons.warning),
                  label: const Text("Full"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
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