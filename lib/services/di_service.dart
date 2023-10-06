import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

import '../routes.dart';

class DIService {
  static void initialize() {
    GetIt.I.registerSingleton<GoRouter>(GoRouter(routes: configureRoutes()));
  }

  static void initializeConfig() {}
}
