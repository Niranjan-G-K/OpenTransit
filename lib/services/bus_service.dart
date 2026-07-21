import '../models/bus_model.dart';
import '../repositories/bus_repository.dart';

class BusService {
  final BusRepository repository = BusRepository();

  Future<List<BusModel>> fetchBuses() async {
    return await repository.getBuses();
  }
}