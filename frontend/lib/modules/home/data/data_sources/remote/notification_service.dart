import 'dart:developer';

import 'package:socket_io_client/socket_io_client.dart';
import 'package:taxzilla_app/shared/data/resources/api_arguments.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

class NotificationService {
  late Socket socket;
  final String token;

  NotificationService(this.token);

  void connect() {
    socket = io(
        ApiRoutes.notifications,
        OptionBuilder().setTransports([ApiArguments.websocket]).setQuery({
          'authorization': 'Bearer $token'
        }).setExtraHeaders({'authorization': 'Bearer $token'}).build());

    // Connect to the server
    socket.connect();

    // Listen for connection
    socket.onConnect((data) {
      log('Connected to WebSocket server $data');
    });

    socket.on('connection', (data) {
      log('Tag: on connect server $data');
    });

    // Listen for disconnection
    socket.onDisconnect((_) {
      log('Disconnected from WebSocket server');
    });

    // Listen for error events
    socket.onError((data) {
      log('Socket Error: $data');
    });
  }

  void sendMessage(String event, dynamic message) {
    socket.emit(event, message);
  }

  void getNotifications({
    int page = 1,
    int limit = 10,
    String? sortBy,
    String? sortOrder,
    bool? isRead,
  }) {
    final request = {
      'page': page,
      'limit': limit,
      if (sortBy != null) 'sortBy': sortBy,
      if (sortOrder != null) 'sortOrder': sortOrder,
      if (isRead != null) 'isRead': isRead,
    };

    log('Tag:find all Notification Request $request');

    socket.emit('findAllNotifications', request);
  }

  void getSinglenotification(String notificationId) {
    final request = {'id': notificationId};

    log('Tag: Get Single Notification Request $request');

    socket.emit('findOneNotification', request);
  }

  void updateNotification(String id, {required bool isRead}) {
    final request = {
      'notificationId': id,
      'isRead': isRead,
    };

    log('Tag: Update Notification Request $request');
    socket.emit('updateNotification', request);
  }

  void markAllAsRead() {
    socket.emit('markAllAsRead');
  }

  void getUnredCount() {
    socket.emit('unreadCount');
  }

  void listenToEvent(String event, Function(dynamic) callback) {
    socket.on(event, (data) {
      callback(data);
    });
  }

  void disconnect() {
    socket.disconnect();
  }

  void dispose() {
    socket.dispose();
  }
}
