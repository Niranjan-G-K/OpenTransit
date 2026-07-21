class FavoriteModel {
  final int busId;
  final String busNumber;
  final String destination;

  FavoriteModel({
    required this.busId,
    required this.busNumber,
    required this.destination,
  });

  factory FavoriteModel.fromJson(Map<String, dynamic> json) {
    return FavoriteModel(
      busId: json["bus_id"],
      busNumber: json["bus_number"],
      destination: json["destination"],
    );
  }
}