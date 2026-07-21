import 'package:socket_io_client/socket_io_client.dart' as io;

import '../models/socket_payloads.dart';
import 'api_service.dart';

class SocketService {
  SocketService._();

  static final SocketService instance = SocketService._();

  io.Socket? _socket;

  bool get isConnected => _socket?.connected ?? false;

  void connect() {
    if (_socket != null) {
      if (!_socket!.connected) {
        _socket!.connect();
      }
      return;
    }

    _socket = io.io(
      ApiService.socketUrl,
      io.OptionBuilder()
          .setTransports(['websocket'])
          .enableForceNew()
          .enableReconnection()
          .build(),
    );

    _socket!
      ..onConnect((_) {
        // ignore: avoid_print
        print("Socket connected");
      })
      ..onDisconnect((_) {
        // ignore: avoid_print
        print("Socket disconnected");
      })
      ..onConnectError((error) {
        // ignore: avoid_print
        print("Socket connect error: $error");
      });

    _socket!.connect();
  }

  void onLocationUpdated(void Function(LocationUpdatePayload) callback) {
    _socket?.off("locationUpdated");
    _socket?.on("locationUpdated", (data) {
      try {
        callback(LocationUpdatePayload.fromSocket(data));
      } catch (error) {
        // ignore: avoid_print
        print("Invalid locationUpdated payload: $error");
      }
    });
  }

  void onCrowdUpdated(void Function(CrowdUpdatePayload) callback) {
    _socket?.off("crowdUpdated");
    _socket?.on("crowdUpdated", (data) {
      try {
        callback(CrowdUpdatePayload.fromSocket(data));
      } catch (error) {
        // ignore: avoid_print
        print("Invalid crowdUpdated payload: $error");
      }
    });
  }

  void removeLocationListener() {
    _socket?.off("locationUpdated");
  }

  void removeCrowdListener() {
    _socket?.off("crowdUpdated");
  }

  void disconnect() {
    _socket?.off("locationUpdated");
    _socket?.off("crowdUpdated");
    _socket?.dispose();
    _socket = null;
  }
}
