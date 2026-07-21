import 'package:flutter/material.dart';

import '../../models/bus_model.dart';
import '../../routes/app_routes.dart';
import '../../services/auth_service.dart';
import '../../services/bus_service.dart';
import '../../widgets/bus_card.dart';
import '../../widgets/location_card.dart';
import '../../widgets/search_bar_widget.dart';
import '../../models/favorite_model.dart';
import '../../services/favorite_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final BusService busService = BusService();
  final AuthService authService = AuthService();

  final FavoriteService favoriteService = FavoriteService();

List<FavoriteModel> favorites = [];
Set<int> favoriteBusIds = {};

final int userId = 1;

  List<BusModel> allBuses = [];
  List<BusModel> filteredBuses = [];

  bool isLoading = true;

  final TextEditingController searchController = TextEditingController();

  @override
void initState() {
  super.initState();
  loadData();
}

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Future<void> loadData() async {
  await Future.wait([
    loadBuses(),
    loadFavorites(),
  ]);
}

  Future<void> loadBuses() async {
    try {
      allBuses = await busService.fetchBuses();

      setState(() {
        filteredBuses = allBuses;
        isLoading = false;
      });
    } catch (e) {
      debugPrint("Error loading buses: $e");

      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> loadFavorites() async {
  try {
    favorites = await favoriteService.getFavorites(userId);

    favoriteBusIds = favorites
        .map((e) => e.busId)
        .toSet();

    if (mounted) {
      setState(() {});
    }
  } catch (e) {
    debugPrint("Favorite Error: $e");
  }
}

Future<void> toggleFavorite(BusModel bus) async {
  try {
    if (favoriteBusIds.contains(bus.busId)) {
      await favoriteService.removeFavorite(
        userId,
        bus.busId,
      );

      setState(() {
        favoriteBusIds.remove(bus.busId);
      });

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "${bus.busNumber} removed from Favorites",
          ),
        ),
      );
    } else {
      await favoriteService.addFavorite(
        userId,
        bus.busId,
      );

      setState(() {
        favoriteBusIds.add(bus.busId);
      });

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "${bus.busNumber} added to Favorites",
          ),
        ),
      );
    }
  } catch (e) {
    debugPrint(e.toString());
  }
}

  void searchBus(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredBuses = allBuses;
      } else {
        filteredBuses = allBuses.where((bus) {
          return bus.busNumber
                  .toLowerCase()
                  .contains(query.toLowerCase()) ||
              bus.destination
                  .toLowerCase()
                  .contains(query.toLowerCase());
        }).toList();
      }
    });
  }

  Future<void> logout() async {
    await authService.logout();

    if (!mounted) return;

    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.login,
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F9FC),

      appBar: AppBar(
  title: const Text("OpenTransit"),
  centerTitle: true,
  actions: [
    IconButton(
      icon: const Icon(Icons.star),
      tooltip: "Favorites",
      onPressed: () {
        Navigator.pushNamed(
          context,
          AppRoutes.favorites,
        );
      },
    ),

    IconButton(
      icon: const Icon(Icons.person),
      tooltip: "Profile",
      onPressed: () {
        Navigator.pushNamed(
          context,
          AppRoutes.profile,
        );
      },
    ),

    IconButton(
      icon: const Icon(Icons.logout),
      tooltip: "Logout",
      onPressed: logout,
    ),
  ],
),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const LocationCard(
              location: "Majestic, Bengaluru",
            ),

            const SizedBox(height: 20),

            SearchBarWidget(
              controller: searchController,
              onChanged: searchBus,
            ),

            const SizedBox(height: 25),

            const Text(
              "Live Nearby Buses",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    AppRoutes.liveMap,
                  );
                },
                icon: const Icon(Icons.map),
                label: const Text(
                  "View Live Map",
                  style: TextStyle(
                    fontSize: 16,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            if (isLoading)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(30),
                  child: CircularProgressIndicator(),
                ),
              )
            else if (filteredBuses.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 40),
                  child: Column(
                    children: [
                      Icon(
                        Icons.search_off,
                        size: 60,
                        color: Colors.grey,
                      ),
                      SizedBox(height: 12),
                      Text(
                        "No buses found",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        "Try another bus number or destination.",
                        style: TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              ...filteredBuses.map(
                  (bus) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: BusCard(
                      bus: bus,
                      isFavorite: favoriteBusIds.contains(bus.busId),
                      onFavoritePressed: () => toggleFavorite(bus),
                    ),
                  ),
                ),
          ],
        ),
      ),
    );
  }
}