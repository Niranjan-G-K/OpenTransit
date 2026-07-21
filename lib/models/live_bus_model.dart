class LiveBusModel {
  final String currentStop;
  final String nextStop;
  final String eta;
  final String crowdLevel;
  final String updatedTime;

  const LiveBusModel({
    required this.currentStop,
    required this.nextStop,
    required this.eta,
    required this.crowdLevel,
    required this.updatedTime,
  });
}