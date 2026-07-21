class BusModel {
  final int busId;
  final String busNumber;
  final String destination;
  final String eta;
  final String seatStatus;

  final String currentStop;
  final String nextStop;

  final List<String> stops;

  final double fare;

  final String frequency;

  final String firstBus;

  final String lastBus;

  const BusModel({
    required this.busId,
    required this.busNumber,
    required this.destination,
    required this.eta,
    required this.seatStatus,
    required this.currentStop,
    required this.nextStop,
    required this.stops,
    required this.fare,
    required this.frequency,
    required this.firstBus,
    required this.lastBus,
  });

  factory BusModel.fromJson(Map<String, dynamic> json) {
    return BusModel(
      busId: json["bus_id"],
      busNumber: json["bus_number"],
      destination: json["destination"],
      eta: json["eta"],
      seatStatus: json["seat_status"],
      currentStop: json["current_stop"],
      nextStop: json["next_stop"],
      stops: List<String>.from(json["stops"]),
      fare: double.parse(json["fare"].toString()),
      frequency: json["frequency"],
      firstBus: json["first_bus"],
      lastBus: json["last_bus"],
    );
  }
}