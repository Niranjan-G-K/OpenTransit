class LocationUpdatePayload {
  final int busId;
  final String busNumber;
  final double latitude;
  final double longitude;
  final double speed;
  final double heading;

  const LocationUpdatePayload({
    required this.busId,
    required this.busNumber,
    required this.latitude,
    required this.longitude,
    required this.speed,
    required this.heading,
  });

  factory LocationUpdatePayload.fromSocket(dynamic data) {
    final map = _asMap(data);

    return LocationUpdatePayload(
      busId: _asInt(map["busId"]),
      busNumber: map["busNumber"]?.toString() ?? "",
      latitude: _asDouble(map["latitude"]),
      longitude: _asDouble(map["longitude"]),
      speed: _asDouble(map["speed"]),
      heading: _asDouble(map["heading"]),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "busId": busId,
      "busNumber": busNumber,
      "latitude": latitude,
      "longitude": longitude,
      "speed": speed,
      "heading": heading,
    };
  }
}

class CrowdUpdatePayload {
  final int busId;
  final String status;
  final DateTime? reportedAt;

  const CrowdUpdatePayload({
    required this.busId,
    required this.status,
    this.reportedAt,
  });

  factory CrowdUpdatePayload.fromSocket(dynamic data) {
    final map = _asMap(data);

    return CrowdUpdatePayload(
      busId: _asInt(map["busId"]),
      status: map["status"]?.toString() ?? "Unknown",
      reportedAt: _parseDateTime(map["reportedAt"]),
    );
  }
}

Map<String, dynamic> _asMap(dynamic data) {
  if (data is Map<String, dynamic>) {
    return data;
  }

  if (data is Map) {
    return Map<String, dynamic>.from(data);
  }

  throw FormatException("Expected socket payload map, got ${data.runtimeType}");
}

int _asInt(dynamic value) {
  if (value is int) {
    return value;
  }

  if (value is num) {
    return value.toInt();
  }

  return int.parse(value.toString());
}

double _asDouble(dynamic value) {
  if (value is double) {
    return value;
  }

  if (value is num) {
    return value.toDouble();
  }

  return double.parse(value.toString());
}

DateTime? _parseDateTime(dynamic value) {
  if (value == null) {
    return null;
  }

  if (value is DateTime) {
    return value;
  }

  return DateTime.tryParse(value.toString());
}
