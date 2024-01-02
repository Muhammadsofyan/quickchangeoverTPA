import 'package:dio/dio.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:mqtt_client/mqtt_server_client.dart';

import '../routes.dart';

class DIService {
  static void initialize() {
    GetIt.I.registerSingleton<GoRouter>(GoRouter(routes: configureRoutes()));
    GetIt.I.registerSingleton<MqttServerClient>(
        // MqttServerClient('test.mosquitto.org', ''));
        MqttServerClient('10.192.9.11', ''));
    GetIt.I.registerLazySingleton<FlutterLocalNotificationsPlugin>(
        () => FlutterLocalNotificationsPlugin());
  }

  static void initializeConfig(Dio dio) {
    GetIt.I.registerSingleton<Dio>(dio);
  }
}
