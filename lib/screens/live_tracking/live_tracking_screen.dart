import 'package:flutter/material.dart';

import '../../models/bus_model.dart';
import '../../services/crowd_service.dart';
import '../../services/socket_service.dart';

import '../../widgets/live_tracking/crowd_status_card.dart';
import '../../widgets/live_tracking/eta_card.dart';
import '../../widgets/live_tracking/report_card.dart';
import '../../widgets/live_tracking/route_progress_card.dart';

class LiveTrackingScreen extends StatefulWidget {
  const LiveTrackingScreen({super.key});

  @override
  State<LiveTrackingScreen> createState() =>
      _LiveTrackingScreenState();
}

class _LiveTrackingScreenState extends State<LiveTrackingScreen> {
  final CrowdService crowdService = CrowdService();
  final SocketService socketService = SocketService.instance;

  late BusModel bus;

  String crowdStatus = "Loading...";
  bool _socketInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (_socketInitialized) {
      return;
    }

    _socketInitialized = true;

    bus = ModalRoute.of(context)!.settings.arguments as BusModel;

    loadCrowd();
    _setupSocket();
  }

  void _setupSocket() {
    socketService.connect();

    socketService.onCrowdUpdated((payload) {
      if (payload.busId != bus.busId) {
        return;
      }

      if (!mounted) {
        return;
      }

      setState(() {
        crowdStatus = payload.status;
      });
    });
  }

  Future<void> loadCrowd() async {
    try {
      final status = await crowdService.getCrowdStatus(bus.busId);

      if (!mounted) {
        return;
      }

      setState(() {
        crowdStatus = status;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }

      setState(() {
        crowdStatus = bus.seatStatus;
      });
    }
  }

  Future<void> report(String status) async {
    await crowdService.reportCrowd(
      busId: bus.busId,
      status: status,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F9FC),
      appBar: AppBar(
        title: Text("Bus ${bus.busNumber}"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 20),
            RouteProgressCard(
              bus: bus,
            ),
            EtaCard(
              eta: bus.eta,
            ),
            CrowdStatusCard(
              status: crowdStatus,
              onSeatsAvailable: () => report("Seats Available"),
              onStandingOnly: () => report("Standing Only"),
              onFull: () => report("Full"),
            ),
            const ReportCard(),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    socketService.removeCrowdListener();
    super.dispose();
  }
}
