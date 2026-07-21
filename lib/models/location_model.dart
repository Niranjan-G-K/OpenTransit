import 'socket_payloads.dart';

class LocationModel {
  final int busId;
  final String busNumber;
  final double latitude;
  final double longitude;
  final double speed;
  final double heading;

  LocationModel({
    required this.busId,
    required this.busNumber,
    required this.latitude,
    required this.longitude,
    required this.speed,
    required this.heading,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      busId: json["bus_id"],
      busNumber: json["bus_number"],
      latitude: double.parse(json["latitude"].toString()),
      longitude: double.parse(json["longitude"].toString()),
      speed: double.parse(json["speed"].toString()),
      heading: double.parse(json["heading"].toString()),
    );
  }

  factory LocationModel.fromSocket(dynamic data) {
    final payload = LocationUpdatePayload.fromSocket(data);

    return LocationModel(
      busId: payload.busId,
      busNumber: payload.busNumber,
      latitude: payload.latitude,
      longitude: payload.longitude,
      speed: payload.speed,
      heading: payload.heading,
    );
  }
}