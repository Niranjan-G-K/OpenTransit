import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../../models/location_model.dart';
import '../../models/route_model.dart';
import '../../services/location_service.dart';
import '../../services/route_service.dart';
import '../../services/socket_service.dart';
import '../../widgets/bus_stop_marker.dart';
import '../../widgets/route_timeline.dart';

class LiveMapScreen extends StatefulWidget {
  const LiveMapScreen({super.key});

  @override
  State<LiveMapScreen> createState() => _LiveMapScreenState();
}

class _LiveMapScreenState extends State<LiveMapScreen> {
  final LocationService locationService = LocationService();
  final SocketService socketService = SocketService.instance;
  final MapController mapController = MapController();

  final Map<int, LocationModel> buses = {};
  final Map<int, LatLng> animatedPositions = {};

  List<RouteStop> currentRoute = [];
  List<LatLng> routePoints = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    _loadInitialLocations().then((_) {
      if (buses.isNotEmpty) {
        loadRoute(buses.values.first.busNumber);
      }
    });

    socketService.connect();

    socketService.onLocationUpdated((payload) async {
      final updatedBus = LocationModel.fromSocket(payload.toJson());

      final oldBus = buses[updatedBus.busId];

      buses[updatedBus.busId] = updatedBus;

      if (oldBus == null) {
        animatedPositions[updatedBus.busId] =
            LatLng(updatedBus.latitude, updatedBus.longitude);

        if (mounted) {
          setState(() {});
        }

        return;
      }

      await animateBus(oldBus, updatedBus);

      debugPrint("🚌 ${updatedBus.busNumber} updated");
    });
  }

  @override
  void dispose() {
    socketService.removeLocationListener();
    super.dispose();
  }

  Future<void> _loadInitialLocations() async {
    try {
      final locations = await locationService.getLocations();

      for (final bus in locations) {
        buses[bus.busId] = bus;

        animatedPositions[bus.busId] =
            LatLng(bus.latitude, bus.longitude);
      }

      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<void> loadRoute(String busNumber) async {
    try {
      final route = await RouteService.getRoute(busNumber);

      if (!mounted) return;

      setState(() {
        currentRoute = route;

        routePoints = route
            .map((e) => LatLng(e.latitude, e.longitude))
            .toList();
      });
    } catch (e) {
      debugPrint("Route Error: $e");
    }
  }

  RouteStop? getNearestStop(LocationModel bus) {
  if (currentRoute.isEmpty) return null;

  double minDistance = double.infinity;
  RouteStop? nearest;

  for (final stop in currentRoute) {
    final distance = const Distance().as(
      LengthUnit.Meter,
      LatLng(bus.latitude, bus.longitude),
      LatLng(stop.latitude, stop.longitude),
    );

    if (distance < minDistance) {
      minDistance = distance;
      nearest = stop;
    }
  }

  return nearest;
}

int getETA(LocationModel bus, RouteStop stop) {
  final distance = const Distance().as(
    LengthUnit.Meter,
    LatLng(bus.latitude, bus.longitude),
    LatLng(stop.latitude, stop.longitude),
  );

  final speed = bus.speed <= 0 ? 20 : bus.speed;

  final etaMinutes =
      (distance / (speed * 1000 / 60)).ceil();

  return etaMinutes;
}

  Future<void> animateBus(
    LocationModel oldBus,
    LocationModel newBus,
  ) async {
    final start = LatLng(
      oldBus.latitude,
      oldBus.longitude,
    );

    final end = LatLng(
      newBus.latitude,
      newBus.longitude,
    );

    final distance = const Distance().as(
      LengthUnit.Meter,
      start,
      end,
    );

    int steps = (distance / 3).round();

    if (steps < 10) steps = 10;
    if (steps > 80) steps = 80;

    for (int i = 1; i <= steps; i++) {
      if (!mounted) return;

      final lat = start.latitude +
          (end.latitude - start.latitude) * i / steps;

      final lng = start.longitude +
          (end.longitude - start.longitude) * i / steps;

      setState(() {
        animatedPositions[newBus.busId] = LatLng(lat, lng);
      });

      await Future.delayed(
        const Duration(milliseconds: 25),
      );
    }
  }
    Color getBusColor(double speed) {
    if (speed == 0) {
      return Colors.grey;
    }

    if (speed < 20) {
      return Colors.orange;
    }

    return Colors.green;
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Live Bus Map"),
      ),
      body: FlutterMap(
        mapController: mapController,
        options: const MapOptions(
          initialCenter: LatLng(12.9716, 77.5946),
          initialZoom: 13,
        ),
        children: [
          TileLayer(
            urlTemplate:
                "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
            userAgentPackageName: "com.opentransit.app",
          ),

          // Route Polyline
          if (routePoints.isNotEmpty)
            PolylineLayer(
              polylines: [
                Polyline(
                  points: routePoints,
                  strokeWidth: 5,
                  color: Colors.blue,
                ),
              ],
            ),

          MarkerLayer(
            markers: currentRoute.map((stop) {
              return Marker(
                point: LatLng(
                  stop.latitude,
                  stop.longitude,
                ),
                width: 90,
                height: 70,
                child: BusStopMarker(
                  stopName: stop.stopName,
                  isCurrent: buses.isNotEmpty &&
                      getNearestStop(buses.values.first)?.stopId ==
                          stop.stopId,
                ),
              );
            }).toList(),
          ),

          MarkerLayer(
            markers: buses.values.map((bus) {
              final position =
                  animatedPositions[bus.busId] ??
                  LatLng(
                    bus.latitude,
                    bus.longitude,
                  );

              return Marker(
                point: position,
                width: 90,
                height: 90,
                child: GestureDetector(
                  onTap: () async {
                    // Load this bus's route
                    await loadRoute(bus.busNumber);

                  showModalBottomSheet(
  context: context,
  isScrollControlled: true,
  builder: (_) {
    final current = getNearestStop(bus);

    return Container(
      padding: const EdgeInsets.all(20),
      height: 500,
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [

          Text(
            bus.busNumber,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            "Speed ${bus.speed.toStringAsFixed(1)} km/h",
          ),

          const SizedBox(height: 20),

          Expanded(
            child: RouteTimeline(
              stops: currentRoute,
              currentStop: current,
              etaBuilder: (stop) =>
                  getETA(bus, stop),
            ),
          ),
        ],
      ),
    );
  },
);
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                              BorderRadius.circular(8),
                          boxShadow: const [
                            BoxShadow(
                              blurRadius: 4,
                              color: Colors.black26,
                            ),
                          ],
                        ),
                        child: Text(
                          bus.busNumber,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Transform.rotate(
                        angle: bus.heading * math.pi / 180,
                        child: Icon(
                          Icons.directions_bus,
                          size: 42,
                          color: getBusColor(bus.speed),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.my_location),
        onPressed: () {
          if (animatedPositions.isNotEmpty) {
            mapController.move(
              animatedPositions.values.first,
              15,
            );
          }
        },
      ),
    );
  }
}