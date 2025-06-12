import 'dart:async';
import 'dart:developer';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_flavor/flutter_flavor.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:path_provider/path_provider.dart';
import 'package:keep_screen_on/keep_screen_on.dart';

import 'helpers/bloc_observer.dart';
import 'my_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  initializeDateFormatting();

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  FlutterError.onError = (details) {
    log(details.exceptionAsString(), stackTrace: details.stack);
  };

  Bloc.observer = const SunnahBlocObserver();
  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: kIsWeb
        ? HydratedStorage.webStorageDirectory
        : await getTemporaryDirectory(),
  );

  FlavorConfig(
    name: "DEV",
    color: Colors.green,
    location: BannerLocation.topStart,
    variables: {
      // "baseUrl": "https://qco.dzuliot.my.id",
      // "loginUrl": "https://login.dzuliot.my.id/api/Login",
      // "logoutUrl": "https://login.dzuliot.my.id/api/Logout",
      // "rfidUrl": "https://login.dzuliot.my.id/api/RFID",
      "baseUrl": "http://192.168.1.57:3000/api/qco",
      // "baseUrl": "http://10.160.50.14:443/be/api/qco",


      // "loginUrl": "http://192.168.2.101:8000/api/Login",
      // "logoutUrl": "http://192.168.2.101:8000/api/Logout",
      // "rfidUrl": "http://192.168.2.101:8000/api/RFID",
      "mqttBroker": 'techpack-iot.duckdns.org',
      "username": "",
      "password": "",
    },
  );

  runZonedGuarded(
    () => runApp(
      EasyLocalization(
        startLocale: const Locale('id', 'ID'),
        saveLocale: true,
        supportedLocales: const [Locale('en', 'US'), Locale('id', 'ID')],
        path: 'assets/translations',
        fallbackLocale: const Locale('id', 'ID'),
        child: const MyApp(),
      ),
    ),
    (error, stackTrace) => log(error.toString(), stackTrace: stackTrace),
  );
  // KeepScreenOn.turnOn();
}
