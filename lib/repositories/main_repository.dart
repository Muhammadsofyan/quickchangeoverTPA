import 'dart:io';

import 'package:dio/io.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:dio/dio.dart';
import 'package:flutter_flavor/flutter_flavor.dart';
import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';
import 'package:quick_change_over/models/base_response.dart';

import '../services/di_service.dart';

class MainRepository {
  Future<BaseResponse> init() async {
    try {
      await _initHive();

      await setConfig();
      return BaseResponse(statusCode: 1);
    } catch (e) {
      return BaseResponse(statusCode: 0);
    }
  }

  Future<void> _initHive() async {
    final dir = await getApplicationDocumentsDirectory();
    Hive.init('${dir.path}/hive_db');
  }

  Future<void> setConfig() async {
    Dio dio = await _setupDio();
    DIService.initializeConfig(dio);

    await _setupLocalNotification();
    // await FirebaseMessaging.instance.requestPermission();
    // await FirebaseMessaging.instance
    //     .setForegroundNotificationPresentationOptions(
    //         alert: true, badge: true, sound: true);
    // await _setupFCM();
  }

  Future<Dio> _setupDio() async {
    BaseOptions options = BaseOptions(
        baseUrl: FlavorConfig.instance.variables["baseUrl"],
        connectTimeout: const Duration(seconds: 8),
        receiveTimeout: const Duration(seconds: 8),
        sendTimeout: const Duration(seconds: 8),
        headers: {
          'accept': 'application/json',
        });

    Dio dio = Dio(options);

    (dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
      HttpClient client = HttpClient();
      client.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      return client;
    };

    dio.interceptors.add(LogInterceptor(
      responseBody: true,
      error: true,
      request: true,
      requestBody: true,
      // requestHeader: true,
      // responseHeader: true,
    ));

    return dio;
  }

  /// Create a [AndroidNotificationChannel] for heads up notifications
  AndroidNotificationChannel androidChannel = AndroidNotificationChannel(
    'high_importance_channel', // id
    'High Importance Notifications', // title
    // 'This channel is used for important notifications.', // description
    importance: Importance.max,
    enableVibration: true,
    playSound: true,
    enableLights: true,
  );

  Future _setupLocalNotification() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/quick_change_over');
    final DarwinInitializationSettings initializationSettingsIOS =
        DarwinInitializationSettings();

    final InitializationSettings initializationSettings =
        InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );

    await GetIt.I<FlutterLocalNotificationsPlugin>().initialize(
      initializationSettings,
      // onSelectNotification: _selectNotification,
    );

    // if (Platform.isAndroid) {
    //  final androidPlugin = GetIt.I<FlutterLocalNotificationsPlugin>()
    //     .resolvePlatformSpecificImplementation<
    //         AndroidFlutterLocalNotificationsPlugin>();

    //   if (androidPlugin != null) {
    //     // Delete the existing channel if it exists
    //     await androidPlugin.deleteNotificationChannel(androidChannel.id);
    //     print('Notification channel deleted.');

    //     // Recreate the notification channel
    //     await androidPlugin.createNotificationChannel(androidChannel);
    //     print('Notification channel recreated.');
    //   }
    // }
  }

  Future _selectNotification(String? payload) async {
    if (payload != null) {}

    // return GetIt.I<NavigationServiceMain>()
    //     .pushReplacementNamed('/notification');
  }

  // _setupFCM() {
  //   FirebaseMessaging.onBackgroundMessage(myBackgroundMessageHandler);
  //   FirebaseMessaging.onMessage.listen((RemoteMessage message) {
  //     RemoteNotification? notification = message.notification;
  //     AndroidNotification? android = message.notification?.android;

  //     if (notification != null && android != null) {
  //       GetIt.I<FlutterLocalNotificationsPlugin>().show(
  //         notification.hashCode,
  //         notification.title,
  //         notification.body,
  //         NotificationDetails(
  //           android: AndroidNotificationDetails(
  //             androidChannel.id,
  //             androidChannel.name,
  //             // androidChannel.description,
  //           ),
  //         ),
  //       );
  //     }
  //   });
  // }

  // Future<dynamic> myBackgroundMessageHandler(RemoteMessage message) async {
  //   await Firebase.initializeApp();
  // }
}
