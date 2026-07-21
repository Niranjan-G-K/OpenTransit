class RouteStop {
  final int stopId;
  final String stopName;
  final int stopOrder;
  final double latitude;
  final double longitude;

  RouteStop({
    required this.stopId,
    required this.stopName,
    required this.stopOrder,
    required this.latitude,
    required this.longitude,
  });

  factory RouteStop.fromJson(Map<String, dynamic> json) {
    return RouteStop(
      stopId: json["stop_id"],
      stopName: json["stop_name"],
      stopOrder: json["stop_order"],
      latitude: double.parse(json["latitude"].toString()),
      longitude: double.parse(json["longitude"].toString()),
    );
  }
}