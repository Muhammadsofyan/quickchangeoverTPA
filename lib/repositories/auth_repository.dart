import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';
import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart';

import '../helpers/base_repository.dart';
import '../models/base_response.dart';
import '../models/user.dart';
import '../utils/api.dart';
import '../utils/constant.dart';

class AuthRepository extends BaseRepository {
  Future<BaseResponse> login(String email, String password) async {
    final response = await post(kApiLogin, data: {
      'email': email,
      'password': password,
      'fcm_token': '',
    });

    if (response.statusCode == 200) {
      final user = User.fromJson(response.data);

      final box = await Hive.openLazyBox(boxUser);
      await box.put(kUserData, user);
      await box.put(kToken, response.data['token']);

      return BaseResponse(
        statusCode: response.statusCode,
        data: user,
      );
    }

    return response;
  }

  Future<BaseResponse> logout() async {
    try {
      final client = GetIt.I<MqttServerClient>();

      final box = await Hive.openLazyBox(boxUser);
      final user = (await box.get(kUserData)) as User;

      if (client.connectionStatus!.state == MqttConnectionState.connected) {
        client.unsubscribe(user.roleName);
        client.disconnect();
      }

      await box.delete(kUserData);
      await box.delete(kToken);

      return BaseResponse(
        statusCode: 200,
      );
    } catch (e) {
      return BaseResponse(statusCode: 500, message: e.toString());
    }
  }

  // Future<BaseResponse> setFCM(String uuid) async {
  //   final firebaseMessaging = GetIt.I<FirebaseMessaging>();
  //   final fcmToken = await firebaseMessaging.getToken();
  //   final response = await put('$kApiFCMToken/$uuid',
  //       queryParameters: {'fcm_token': fcmToken});

  //   return response;
  // }
}
