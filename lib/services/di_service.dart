import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

import '../routes.dart';

class DIService {
  static void initialize() {
    GetIt.I.registerSingleton<GoRouter>(GoRouter(routes: configureRoutes()));
    GetIt.I.registerSingleton<FirebaseMessaging>(FirebaseMessaging.instance);
    GetIt.I.registerLazySingleton<FlutterLocalNotificationsPlugin>(
        () => FlutterLocalNotificationsPlugin());

    GetIt.I
        .registerSingleton<FirebaseRemoteConfig>(FirebaseRemoteConfig.instance);
  }

  static void initializeConfig(Dio dio) {
    GetIt.I.registerSingleton<Dio>(dio);
  }
}
